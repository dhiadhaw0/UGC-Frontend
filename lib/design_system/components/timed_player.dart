import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:video_player/video_player.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';

/// Lien entre un lecteur et l'écran qui l'entoure : l'écran lit la position
/// courante (pour annoter une seconde précise) et demande des déplacements
/// (cliquer un commentaire horodaté).
class PlaybackHandle {
  /// Position de lecture courante.
  final ValueNotifier<Duration> position = ValueNotifier(Duration.zero);

  /// Déplacement demandé par l'écran ; le lecteur le consomme.
  final ValueNotifier<Duration?> seekRequest = ValueNotifier(null);

  // ignore: use_setters_to_change_properties, une demande, pas une propriété.
  void seekTo(Duration target) => seekRequest.value = target;

  void dispose() {
    position.dispose();
    seekRequest.dispose();
  }
}

/// « 02:05 » ou « 1:02:05 » : position dans un média.
String formatTimecode(int milliseconds) {
  final total = Duration(milliseconds: milliseconds < 0 ? 0 : milliseconds);
  final h = total.inHours;
  final m = total.inMinutes.remainder(60).toString().padLeft(2, '0');
  final s = total.inSeconds.remainder(60).toString().padLeft(2, '0');
  return h > 0 ? '$h:$m:$s' : '$m:$s';
}

/// Construit le lecteur d'une vidéo ou d'un son ; remplaçable dans les tests
/// (le vrai lecteur a besoin d'une plateforme).
typedef TimedPlayerBuilder = Widget Function(
  BuildContext context, {
  required String url,
  required PlaybackHandle handle,
  required bool audioOnly,
});

final timedPlayerBuilderProvider = Provider<TimedPlayerBuilder>(
  (ref) =>
      (context, {required url, required handle, required audioOnly}) =>
          TimedPlayer(url: url, handle: handle, audioOnly: audioOnly),
);

/// Lecteur avec position, barre de progression et déplacement à la demande.
class TimedPlayer extends StatefulWidget {
  const new({
    required this.url,
    required this.handle,
    this.audioOnly = false,
    super.key,
  });

  final String url;
  final PlaybackHandle handle;
  final bool audioOnly;

  @override
  State<TimedPlayer> createState() => _TimedPlayerState();
}

class _TimedPlayerState extends State<TimedPlayer> {
  late final VideoPlayerController _controller =
      VideoPlayerController.networkUrl(Uri.parse(widget.url));
  bool _failed = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_sync);
    widget.handle.seekRequest.addListener(_onSeek);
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

  void _sync() {
    if (!mounted) return;
    widget.handle.position.value = _controller.value.position;
    setState(() {});
  }

  void _onSeek() {
    final target = widget.handle.seekRequest.value;
    if (target == null) return;
    widget.handle.seekRequest.value = null;
    unawaited(_controller.seekTo(target));
  }

  @override
  void dispose() {
    widget.handle.seekRequest.removeListener(_onSeek);
    _controller.removeListener(_sync);
    unawaited(_controller.dispose());
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (_failed) return Text(l10n.mediaVideoError);
    if (!_controller.value.isInitialized) {
      return const Center(child: CircularProgressIndicator());
    }
    final value = _controller.value;
    final total = value.duration.inMilliseconds;
    final position = value.position.inMilliseconds.clamp(0, total);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (!widget.audioOnly)
          AspectRatio(
            aspectRatio: value.aspectRatio,
            child: VideoPlayer(_controller),
          ),
        Row(
          children: [
            IconButton(
              tooltip: value.isPlaying
                  ? l10n.mediaPlayerPause
                  : l10n.mediaPlayerPlay,
              icon: Icon(value.isPlaying ? Icons.pause : Icons.play_arrow),
              onPressed: () => unawaited(
                value.isPlaying ? _controller.pause() : _controller.play(),
              ),
            ),
            Expanded(
              child: Slider(
                semanticFormatterCallback: (v) => formatTimecode(v.round()),
                label: formatTimecode(position),
                value: position.toDouble(),
                max: total <= 0 ? 1 : total.toDouble(),
                onChanged: (v) => unawaited(
                  _controller.seekTo(Duration(milliseconds: v.round())),
                ),
              ),
            ),
            Text(
              '${formatTimecode(position)} / ${formatTimecode(total)}',
              style: context.text.bodySmall,
            ),
            const SizedBox(width: AppSpacing.sm),
          ],
        ),
      ],
    );
  }
}
