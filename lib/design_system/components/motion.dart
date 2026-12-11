import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Apparition d'un élément : fondu + léger glissement vers le haut, une seule
/// fois. [index] décale les éléments d'une liste (effet « en cascade »).
///
/// Respecte « réduire les animations » : l'élément est alors affiché tout de
/// suite. L'animation est finie (jamais de boucle) : `pumpAndSettle` aboutit.
class Reveal extends StatefulWidget {
  const new({required this.child, this.index = 0, super.key});

  final Widget child;

  /// Rang de l'élément dans la liste ; au-delà de 8 l'attente ne grandit plus.
  final int index;

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> with SingleTickerProviderStateMixin {
  late final int _steps = widget.index.clamp(0, 8);
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppDurations.enter + AppDurations.stagger * _steps,
  );

  // L'attente fait partie de l'animation (un intervalle) : pas de minuteur.
  late final Animation<double> _curve = CurvedAnimation(
    parent: _controller,
    curve: Interval(_delayFraction, 1, curve: Curves.easeOutCubic),
  );
  bool _started = false;

  double get _delayFraction =>
      (AppDurations.stagger * _steps).inMilliseconds /
      (AppDurations.enter + AppDurations.stagger * _steps).inMilliseconds;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_started) return;
    _started = true;
    if (MediaQuery.of(context).disableAnimations) {
      _controller.value = 1;
    } else {
      _controller.forward();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _curve,
      child: AnimatedBuilder(
        animation: _curve,
        builder: (context, child) => Transform.translate(
          offset: Offset(0, AppSpacing.xl * (1 - _curve.value)),
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}

/// Effet « pression » : l'élément s'enfonce un peu au toucher et grossit un
/// peu au survol (web). N'intercepte aucun geste : le contrôle à l'intérieur
/// garde son propre `onTap`.
class PressScale extends StatefulWidget {
  const new({required this.child, super.key});

  final Widget child;

  @override
  State<PressScale> createState() => _PressScaleState();
}

class _PressScaleState extends State<PressScale> {
  static const double _pressed = 0.97;
  static const double _hovered = 1.015;

  bool _down = false;
  bool _over = false;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    final scale = _down ? _pressed : (_over ? _hovered : 1.0);
    return MouseRegion(
      onEnter: (_) => setState(() => _over = true),
      onExit: (_) => setState(() => _over = false),
      child: Listener(
        onPointerDown: (_) => setState(() => _down = true),
        onPointerUp: (_) => setState(() => _down = false),
        onPointerCancel: (_) => setState(() => _down = false),
        child: AnimatedScale(
          scale: scale,
          duration: reduce ? Duration.zero : AppDurations.fast,
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}

/// Entier qui « monte » de 0 jusqu'à [value] (une fois, puis à chaque
/// changement de valeur). Le texte reste lisible tel quel par les lecteurs
/// d'écran.
class CountUpText extends StatelessWidget {
  const new({required this.value, this.style, super.key});

  final int value;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final reduce = MediaQuery.of(context).disableAnimations;
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: reduce ? Duration.zero : AppDurations.count,
      curve: Curves.easeOutCubic,
      builder: (context, shown, _) => Text('$shown', style: style),
    );
  }
}
