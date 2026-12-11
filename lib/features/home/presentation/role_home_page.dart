import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/state_views.dart';

/// Accueil vide d'un rôle (F1). Remplacé phase après phase par les vrais écrans.
class RoleHomePage extends StatelessWidget {
  const new({
    required this.title,
    required this.body,
    this.icon = Icons.dashboard_outlined,
    super.key,
  });

  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return EmptyView(title: title, message: body, icon: icon);
  }
}
