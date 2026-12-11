import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/motion.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

/// Les helpers de formulaire partagés restent importables d'ici.
export 'package:yougc/design_system/components/form_widgets.dart';

/// Largeur maximale d'un formulaire d'authentification.
const double _formMaxWidth = 440;

/// Mise en page commune : contenu centré, défilant (clavier), largeur bornée.
class AuthScaffold extends StatelessWidget {
  const new({
    required this.title,
    required this.children,
    this.subtitle,
    this.showBack = false,
    super.key,
  });

  final String title;
  final String? subtitle;
  final List<Widget> children;

  /// Affiche une flèche de retour (pages atteintes depuis la connexion).
  final bool showBack;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: showBack ? AppBar() : null,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: _formMaxWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Reveal(
                    child: HeroBanner(
                      title: title,
                      subtitle: subtitle,
                      header: const Align(
                        alignment: AlignmentDirectional.centerStart,
                        child: BrandWordmark(),
                      ),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  ...children,
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
