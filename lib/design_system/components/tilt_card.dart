import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';

/// Carte qui s'incline en 3D vers le doigt (ou la souris) et reflète un éclat
/// de lumière, puis revient en place d'un ressort. Rien ne boucle : tant
/// qu'on ne touche pas, rien ne bouge. Le toucher normal (un tap) traverse.
/// Sans effet si l'utilisateur réduit les animations.
class TiltCard extends StatefulWidget {
  const new({required this.child, this.maxTilt = 0.16, this.radius, super.key});

  final Widget child;

  /// Inclinaison maximale, en radians.
  final double maxTilt;

  /// Rayon des coins, pour que l'éclat ne dépasse pas de la carte.
  final BorderRadius? radius;

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard> {
  /// Position du doigt dans la carte, de -1 à 1 (null = au repos).
  Offset? _pos;

  void _update(Offset local) {
    final box = context.findRenderObject();
    if (box is! RenderBox || !box.hasSize) return;
    final w = box.size.width;
    final h = box.size.height;
    if (w <= 0 || h <= 0) return;
    setState(() {
      _pos = Offset(
        (local.dx / w * 2 - 1).clamp(-1.0, 1.0),
        (local.dy / h * 2 - 1).clamp(-1.0, 1.0),
      );
    });
  }

  void _reset() {
    if (_pos != null) setState(() => _pos = null);
  }

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return widget.child;
    final pos = _pos;
    final active = pos != null;
    final dx = pos?.dx ?? 0;
    final dy = pos?.dy ?? 0;
    return MouseRegion(
      onHover: (e) => _update(e.localPosition),
      onExit: (_) => _reset(),
      child: Listener(
        onPointerDown: (e) => _update(e.localPosition),
        onPointerMove: (e) => _update(e.localPosition),
        onPointerUp: (_) => _reset(),
        onPointerCancel: (_) => _reset(),
        child: TweenAnimationBuilder<Offset>(
          tween: Tween(end: Offset(dx, dy)),
          // Suit vite le doigt, revient avec un petit rebond.
          duration: Duration(milliseconds: active ? 120 : 520),
          curve: active ? Curves.easeOut : Curves.elasticOut,
          builder: (context, v, child) {
            final matrix = Matrix4.identity()
              ..setEntry(3, 2, 0.0014)
              ..rotateX(-v.dy * widget.maxTilt)
              ..rotateY(v.dx * widget.maxTilt);
            return Transform(
              alignment: Alignment.center,
              transform: matrix,
              child: Stack(
                fit: StackFit.passthrough,
                children: [
                  child!,
                  // Éclat de lumière qui glisse à l'opposé du doigt.
                  Positioned.fill(
                    child: IgnorePointer(
                      child: ClipRRect(
                        borderRadius: widget.radius ?? BorderRadius.zero,
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment(-v.dx - 1, -v.dy - 1),
                              end: Alignment(-v.dx + 1, -v.dy + 1),
                              colors: [
                                AppPalette.white.withValues(
                                  alpha: 0.22 * (v.distance.clamp(0, 1)),
                                ),
                                AppPalette.white.withValues(alpha: 0),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
          child: widget.child,
        ),
      ),
    );
  }
}
