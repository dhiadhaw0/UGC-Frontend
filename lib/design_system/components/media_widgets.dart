import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Construit l'affichage d'une image distante (remplaçable dans les tests).
typedef NetworkImageBuilder = Widget Function(
  BuildContext context,
  String url, {
  BoxFit fit,
});

/// Clé de cache d'une URL : **sans** la partie signée (`?X-Amz-…`), sinon chaque
/// nouvelle signature referait télécharger la même image.
String imageCacheKey(String url) {
  final query = url.indexOf('?');
  return query < 0 ? url : url.substring(0, query);
}

Widget _cachedImage(
  BuildContext context,
  String url, {
  BoxFit fit = BoxFit.cover,
}) {
  return CachedNetworkImage(
    imageUrl: url,
    cacheKey: imageCacheKey(url),
    fit: fit,
    placeholder: (context, _) =>
        ColoredBox(color: context.colors.surfaceContainerHighest),
    errorWidget: (context, _, _) => ColoredBox(
      color: context.colors.surfaceContainerHighest,
      child: Icon(
        Icons.broken_image_outlined,
        color: context.colors.onSurfaceVariant,
      ),
    ),
  );
}

/// Dimensions d'une image distante (`null` si elle est illisible) : sert à
/// afficher l'image sans la déformer quand on y place un repère. Remplaçable
/// dans les tests.
// Le type d'un provider `family` n'est pas exporté : laissé inféré.
// ignore: specify_nonobvious_property_types
final imageSizeProvider = FutureProvider.autoDispose.family<Size?, String>((
  ref,
  url,
) {
  final completer = Completer<Size?>();
  final stream = CachedNetworkImageProvider(
    url,
    cacheKey: imageCacheKey(url),
  ).resolve(ImageConfiguration.empty);
  late final ImageStreamListener listener;
  listener = ImageStreamListener(
    (info, _) {
      if (!completer.isCompleted) {
        completer.complete(
          Size(info.image.width.toDouble(), info.image.height.toDouble()),
        );
      }
      stream.removeListener(listener);
    },
    onError: (_, _) {
      if (!completer.isCompleted) completer.complete(null);
      stream.removeListener(listener);
    },
  );
  stream.addListener(listener);
  ref.onDispose(() => stream.removeListener(listener));
  return completer.future;
});

final networkImageBuilderProvider = Provider<NetworkImageBuilder>(
  (ref) => _cachedImage,
);

/// Vignette d'un média (image, vidéo, audio, document) avec aperçu.
///
/// Une vidéo n'est jamais chargée dans la liste : un pictogramme « lecture »
/// remplace l'aperçu, la lecture démarre dans le lecteur plein écran.
class MediaThumbnail extends ConsumerWidget {
  const new({
    required this.url,
    required this.type,
    required this.semanticLabel,
    this.onTap,
    super.key,
  });

  final String url;
  final MediaType type;
  final String semanticLabel;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final Widget content;
    switch (type) {
      case MediaType.IMAGE:
        content = ref.watch(networkImageBuilderProvider)(context, url);
      case MediaType.VIDEO:
        content = ColoredBox(
          color: context.colors.inverseSurface,
          child: Center(
            child: Icon(
              Icons.play_circle_outline,
              size: AppSpacing.xxl + AppSpacing.lg,
              color: context.colors.onInverseSurface,
            ),
          ),
        );
      case MediaType.AUDIO:
      case MediaType.DOCUMENT:
      case MediaType.unknownDefaultOpenApi:
        content = ColoredBox(
          color: context.colors.surfaceContainerHighest,
          child: Center(
            child: Icon(
              type == MediaType.AUDIO
                  ? Icons.audiotrack_outlined
                  : Icons.description_outlined,
              size: AppSpacing.xxl,
            ),
          ),
        );
    }

    return Semantics(
      label: semanticLabel,
      button: onTap != null,
      image: type == MediaType.IMAGE,
      child: ExcludeSemantics(
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.md),
          child: InkWell(onTap: onTap, child: content),
        ),
      ),
    );
  }
}

/// Ouvre un média en plein écran : image zoomable ou lecteur vidéo.
Future<void> showMediaViewer(
  BuildContext context, {
  required String url,
  required MediaType type,
  String? title,
}) {
  return Navigator.of(context).push<void>(
    MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => MediaViewerPage(url: url, type: type, title: title),
    ),
  );
}

class MediaViewerPage extends ConsumerWidget {
  const new({required this.url, required this.type, this.title, super.key});

  final String url;
  final MediaType type;
  final String? title;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: context.colors.scrim,
      appBar: AppBar(
        backgroundColor: context.colors.scrim,
        foregroundColor: context.colors.onInverseSurface,
        title: Text(title ?? ''),
        leading: IconButton(
          tooltip: l10n.mediaClose,
          icon: const Icon(Icons.close),
          onPressed: () => Navigator.of(context).pop(),
        ),
      ),
      body: Center(
        child: type == MediaType.VIDEO
            ? _VideoPlayerView(url: url)
            : InteractiveViewer(
                maxScale: 5,
                child: ref.watch(networkImageBuilderProvider)(
                  context,
                  url,
                  fit: BoxFit.contain,
                ),
              ),
      ),
    );
  }
}

class _VideoPlayerView extends StatefulWidget {
  const new({required this.url});

  final String url;

  @override
  State<_VideoPlayerView> createState() => _VideoPlayerViewState();
}

class _VideoPlayerViewState extends State<_VideoPlayerView> {
  late final VideoPlayerController _controller =
      VideoPlayerController.networkUrl(Uri.parse(widget.url));
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    unawaited(_load());
  }

  Future<void> _load() async {
    try {
      await _controller.initialize();
      if (mounted) setState(() {});
    } on Object {
      if (mounted) setState(() => _failed = true);
    }
  }

  @override
  void dispose() {
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_failed) {
      return Text(
        l10n.mediaVideoError,
        style: TextStyle(color: context.colors.onInverseSurface),
      );
    }
    if (!_controller.value.isInitialized) {
      return const CircularProgressIndicator();
    }
    final playing = _controller.value.isPlaying;
    return Stack(
      alignment: Alignment.center,
      children: [
        AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        ),
        IconButton.filled(
          tooltip: l10n.mediaPlayVideo,
          iconSize: AppSpacing.xxl,
          icon: Icon(playing ? Icons.pause : Icons.play_arrow),
          onPressed: () async {
            if (playing) {
              await _controller.pause();
            } else {
              await _controller.play();
            }
            if (mounted) setState(() {});
          },
        ),
      ],
    );
  }
}
