// MAQUETTE « après » (jetable, hors application) : direction proposée, dessinée
// avec les vrais jetons du design system. Inspirée de cinq références :
// carte à photo + courbe, grands conteneurs doux et jaune sur anthracite,
// verre dépoli, titres à deux graisses, rangée de favoris en pastilles rondes.
// ignore_for_file: type=lint
import 'package:material_ui/material_ui.dart';
import 'package:yougc/design_system/components/brand_widgets.dart';
import 'package:yougc/design_system/components/floating_nav_bar.dart';
import 'package:yougc/design_system/components/wall.dart';
import 'package:yougc/design_system/tokens/app_colors.dart';
import 'package:yougc/design_system/tokens/app_effects.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';

const _photos = [
  AppImages.portrait, AppImages.fashion, AppImages.video, AppImages.product,
  AppImages.event, AppImages.podcast, AppImages.conference, AppImages.crew,
];

bool _dark(BuildContext c) => Theme.of(c).brightness == Brightness.dark;
Color _surf(BuildContext c) => _dark(c) ? AppPalette.night2 : AppPalette.white;
Color _fg(BuildContext c) => _dark(c) ? AppPalette.parchment : AppPalette.ink;
Color _muted(BuildContext c) => _dark(c) ? AppPalette.parchmentDim : AppPalette.taupe;
List<BoxShadow>? _shadow(BuildContext c) => _dark(c) ? null : AppShadows.soft(Brightness.light);
// Accent : jaune plein sur sombre, noir sur clair (le jaune ne se lit pas sur du beige).
Color _chipOn(BuildContext c) => _dark(c) ? AppPalette.sun : AppPalette.ink;
Color _chipOnText(BuildContext c) => _dark(c) ? AppPalette.ink : AppPalette.white;

Widget _photo(String path) =>
    Image.asset(path, fit: BoxFit.cover, errorBuilder: (_, _, _) => const ColoredBox(color: AppPalette.charcoal));

TextStyle? _t(BuildContext c, TextStyle? s, {FontWeight w = FontWeight.w400, Color? color}) =>
    s?.copyWith(fontWeight: w, color: color ?? _fg(c));

/// Titre à deux graisses : « Vos *favoris* ».
class _Title extends StatelessWidget {
  const _Title(this.bold, this.light, {this.big = false});
  final String bold;
  final String light;
  final bool big;
  @override
  Widget build(BuildContext context) {
    final base = big ? Theme.of(context).textTheme.headlineLarge : Theme.of(context).textTheme.titleLarge;
    return Text.rich(TextSpan(children: [
      TextSpan(text: bold, style: _t(context, base, w: FontWeight.w800)),
      TextSpan(text: ' $light', style: _t(context, base, w: FontWeight.w300, color: _muted(context))),
    ]));
  }
}

class _Glass extends StatelessWidget {
  const _Glass({this.icon, this.label, this.dot, this.size = 36});
  final IconData? icon;
  final String? label;
  final Color? dot;
  final double size;
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: AppPalette.ink.withValues(alpha: 0.40),
      borderRadius: BorderRadius.circular(AppRadii.pill),
      border: Border.all(color: AppPalette.white.withValues(alpha: 0.18)),
    ),
    child: Padding(
      padding: label == null ? EdgeInsets.all(size / 4.5) : const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (dot != null) ...[
          DecoratedBox(decoration: BoxDecoration(color: dot, shape: BoxShape.circle), child: const SizedBox.square(dimension: 8)),
          const SizedBox(width: 6),
        ],
        if (icon != null) Icon(icon, size: size / 2, color: AppPalette.white),
        if (label != null) Text(label!, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: AppPalette.white, fontWeight: FontWeight.w700)),
      ]),
    ),
  );
}

class _RoundButton extends StatelessWidget {
  const _RoundButton(this.icon, {this.dot = false});
  final IconData icon;
  final bool dot;
  @override
  Widget build(BuildContext context) => Stack(children: [
    DecoratedBox(
      decoration: BoxDecoration(color: _surf(context), shape: BoxShape.circle, boxShadow: _shadow(context)),
      child: SizedBox.square(dimension: 44, child: Icon(icon, size: 22, color: _fg(context))),
    ),
    if (dot) const Positioned(top: 10, right: 11, child: DecoratedBox(decoration: BoxDecoration(color: AppPalette.sun, shape: BoxShape.circle), child: SizedBox.square(dimension: 10))),
  ]);
}

class _Cta extends StatelessWidget {
  const _Cta(this.label);
  final String label;
  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      gradient: const LinearGradient(colors: [Color(0xFFFFD84A), Color(0xFFFFC400)]),
      borderRadius: BorderRadius.circular(AppRadii.pill),
    ),
    child: SizedBox(height: 56, child: Center(child: Row(mainAxisSize: MainAxisSize.min, children: [
      Text(label, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: AppPalette.ink)),
      const SizedBox(width: 10),
      const DecoratedBox(decoration: BoxDecoration(color: AppPalette.ink, shape: BoxShape.circle), child: SizedBox.square(dimension: 28, child: Icon(Icons.arrow_forward_rounded, size: 16, color: AppPalette.sun))),
    ]))),
  );
}

Widget _nav(int selected) => FloatingNavBar(
  selectedIndex: selected,
  onDestinationSelected: (_) {},
  destinations: const [
    NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Accueil'),
    NavigationDestination(icon: Icon(Icons.event_note_outlined), label: 'Réservations'),
    NavigationDestination(icon: Icon(Icons.chat_bubble_outline), label: 'Messages'),
    NavigationDestination(icon: Icon(Icons.group_outlined), label: 'Créateurs'),
    NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Réglages'),
  ],
);

/// Rangée de favoris : pastilles rondes à photo, anneau jaune pour « disponible ».
class _Favourites extends StatelessWidget {
  const _Favourites();
  @override
  Widget build(BuildContext context) {
    const names = ['Léa', 'Yasmine', 'Sami', 'Karim', 'Nour'];
    return SizedBox(height: 92, child: ListView(scrollDirection: Axis.horizontal, clipBehavior: Clip.none, children: [
      for (final (i, n) in names.indexed)
        Padding(
          padding: const EdgeInsetsDirectional.only(end: 14),
          child: Column(children: [
            DecoratedBox(
              decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: i < 3 ? AppPalette.sun : Colors.transparent, width: 2.5)),
              child: Padding(padding: const EdgeInsets.all(3), child: ClipOval(child: SizedBox.square(dimension: 58, child: _photo(_photos[[0, 1, 3, 4, 5][i]])))),
            ),
            const SizedBox(height: 6),
            Text(n, style: _t(context, Theme.of(context).textTheme.labelMedium, w: FontWeight.w600)),
          ]),
        ),
    ]));
  }
}

// ───────────────────────── 1. Recherche de créateurs ─────────────────────────

class AfterSearch extends StatelessWidget {
  const AfterSearch({super.key});

  Widget _card(BuildContext context, String photo, String name, String meta, String rating, String price, double ratio, {bool available = true, bool fav = false}) {
    final th = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: AppSpacing.md),
      child: DecoratedBox(
        decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppRadii.lg), boxShadow: _shadow(context)),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          child: AspectRatio(
            aspectRatio: ratio,
            child: Stack(fit: StackFit.expand, children: [
              _photo(photo),
              const DecoratedBox(decoration: BoxDecoration(gradient: AppScrims.photoBottom)),
              PositionedDirectional(top: 10, start: 10, child: available ? const _Glass(label: 'Dispo', dot: Color(0xFF3DDC84)) : const SizedBox()),
              PositionedDirectional(top: 8, end: 8, child: _Glass(icon: fav ? Icons.favorite : Icons.favorite_border, size: 36)),
              PositionedDirectional(
                start: 12, end: 12, bottom: 12,
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
                  Row(children: [
                    Flexible(child: Text(name, maxLines: 1, overflow: TextOverflow.ellipsis, style: th.titleMedium?.copyWith(color: AppPalette.white, fontWeight: FontWeight.w800))),
                    const SizedBox(width: 4),
                    const Icon(Icons.verified_rounded, size: 15, color: AppPalette.sun),
                  ]),
                  Text(meta, maxLines: 1, overflow: TextOverflow.ellipsis, style: th.bodySmall?.copyWith(color: AppPalette.white.withValues(alpha: 0.85))),
                  const SizedBox(height: 6),
                  Row(children: [
                    const Icon(Icons.star_rounded, size: 14, color: AppPalette.sun),
                    const SizedBox(width: 2),
                    Text(rating, style: th.labelMedium?.copyWith(color: AppPalette.white, fontWeight: FontWeight.w700)),
                    const Spacer(),
                    Text(price, style: th.labelMedium?.copyWith(color: AppPalette.sun, fontWeight: FontWeight.w800)),
                  ]),
                ]),
              ),
            ]),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;
    final left = [
      _card(context, _photos[0], 'Léa Martin', 'Photographe · Tunis', '4,9', 'dès 150 €', 0.72),
      _card(context, _photos[3], 'Sami T.', 'UGC · Sousse', '4,7', 'dès 90 €', 0.95, fav: true),
      _card(context, _photos[5], 'Nour Studio', 'Audio · Tunis', '4,8', 'dès 200 €', 0.8, available: false),
    ];
    final right = [
      _card(context, _photos[1], 'Yasmine B.', 'Mode · La Marsa', '5,0', 'dès 180 €', 0.95),
      _card(context, _photos[2], 'Atelier Zéro', 'Vidéaste · Sfax', '4,6', 'dès 320 €', 0.72),
      _card(context, _photos[4], 'Karim Films', 'Événement · Tunis', '4,8', 'dès 400 €', 0.9),
    ];
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: _nav(3),
      body: AppWall(
        child: SafeArea(
          bottom: false,
          child: ListView(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 120), children: [
            Row(children: [
              const Expanded(child: _Title('Trouver', 'un créateur', big: true)),
              const _RoundButton(Icons.notifications_none_rounded, dot: true),
            ]),
            const SizedBox(height: AppSpacing.md),
            Row(children: [
              Expanded(
                child: DecoratedBox(
                  decoration: BoxDecoration(color: _surf(context), borderRadius: BorderRadius.circular(AppRadii.pill), boxShadow: _shadow(context)),
                  child: SizedBox(height: 52, child: Row(children: [
                    const SizedBox(width: 16),
                    Icon(Icons.search_rounded, color: _fg(context)),
                    const SizedBox(width: 10),
                    Text('Métier, ville, style…', style: th.bodyMedium?.copyWith(color: _muted(context))),
                  ])),
                ),
              ),
              const SizedBox(width: AppSpacing.sm),
              const DecoratedBox(decoration: BoxDecoration(color: AppPalette.sun, shape: BoxShape.circle), child: SizedBox.square(dimension: 52, child: Icon(Icons.tune_rounded, color: AppPalette.ink))),
            ]),
            const SizedBox(height: AppSpacing.md),
            SizedBox(
              height: 40,
              child: ListView(scrollDirection: Axis.horizontal, children: [
                for (final (i, l) in ['Tous', 'Photo', 'Vidéo', 'UGC', 'Mode', 'Podcast', 'Événement'].indexed)
                  Padding(
                    padding: const EdgeInsetsDirectional.only(end: 8),
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: i == 0 ? _chipOn(context) : _surf(context),
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                        boxShadow: i == 0 ? null : _shadow(context),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Center(child: Text(l, style: th.labelLarge?.copyWith(fontWeight: FontWeight.w700, color: i == 0 ? _chipOnText(context) : _fg(context)))),
                      ),
                    ),
                  ),
              ]),
            ),
            const SizedBox(height: AppSpacing.lg),
            const _Title('Vos', 'favoris'),
            const SizedBox(height: AppSpacing.sm),
            const _Favourites(),
            const SizedBox(height: AppSpacing.md),
            Row(children: [
              Text('128 créateurs vérifiés', style: th.bodyMedium?.copyWith(color: _muted(context))),
              const Spacer(),
              Text('Pertinence', style: _t(context, th.labelLarge, w: FontWeight.w700)),
              Icon(Icons.keyboard_arrow_down_rounded, size: 20, color: _fg(context)),
            ]),
            const SizedBox(height: AppSpacing.md),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(child: Column(children: left)),
              const SizedBox(width: AppSpacing.md),
              Expanded(child: Padding(padding: const EdgeInsets.only(top: 28), child: Column(children: right))),
            ]),
          ]),
        ),
      ),
    );
  }
}

// ───────────────────────── 2. Accueil marque ─────────────────────────

class AfterHome extends StatelessWidget {
  const AfterHome({super.key});

  Widget _todoRow(BuildContext context, IconData icon, String label, String count, {bool last = false}) => Column(children: [
    Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(children: [
        DecoratedBox(decoration: BoxDecoration(color: AppPalette.sun.withValues(alpha: _dark(context) ? 0.18 : 0.28), shape: BoxShape.circle), child: SizedBox.square(dimension: 40, child: Icon(icon, size: 20, color: _dark(context) ? AppPalette.sun : AppPalette.ink))),
        const SizedBox(width: 12),
        Expanded(child: Text(label, style: _t(context, Theme.of(context).textTheme.bodyLarge, w: FontWeight.w600))),
        DecoratedBox(decoration: BoxDecoration(color: _chipOn(context), borderRadius: BorderRadius.circular(AppRadii.pill)), child: Padding(padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4), child: Text(count, style: Theme.of(context).textTheme.labelMedium?.copyWith(color: _chipOnText(context), fontWeight: FontWeight.w800)))),
        const SizedBox(width: 6),
        Icon(Icons.chevron_right_rounded, color: _muted(context)),
      ]),
    ),
    if (!last) Divider(height: 1, color: _muted(context).withValues(alpha: 0.25)),
  ]);

  Widget _quick(BuildContext context, IconData icon, String label) => Expanded(
    child: Column(children: [
      DecoratedBox(decoration: BoxDecoration(color: _surf(context), shape: BoxShape.circle, boxShadow: _shadow(context)), child: SizedBox.square(dimension: 60, child: Icon(icon, color: _dark(context) ? AppPalette.sun : AppPalette.ink))),
      const SizedBox(height: 8),
      Text(label, textAlign: TextAlign.center, maxLines: 2, style: _t(context, Theme.of(context).textTheme.labelMedium, w: FontWeight.w600)),
    ]),
  );

  Widget _section(BuildContext context, String bold, String light, {String? action}) => Padding(
    padding: const EdgeInsets.only(top: AppSpacing.xl, bottom: AppSpacing.sm),
    child: Row(children: [
      Expanded(child: _Title(bold, light)),
      if (action != null) Text(action, style: Theme.of(context).textTheme.labelLarge?.copyWith(color: _dark(context) ? AppPalette.sun : AppPalette.mustard, fontWeight: FontWeight.w700)),
    ]),
  );

  // Pastilles segmentées (comptes fournis par le serveur) : plein, noir, contour.
  Widget _segments(BuildContext context) {
    Widget seg(int flex, String big, String small, {required Color bg, Color? fg, Border? border}) => Expanded(
      flex: flex,
      child: Padding(padding: const EdgeInsetsDirectional.only(end: 6), child: DecoratedBox(
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(AppRadii.pill), border: border),
        child: SizedBox(height: 54, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 14), child: Row(children: [
          Text(big, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800, color: fg ?? _fg(context))),
          const SizedBox(width: 6),
          Flexible(child: Text(small, maxLines: 1, overflow: TextOverflow.clip, style: Theme.of(context).textTheme.labelSmall?.copyWith(color: (fg ?? _fg(context)).withValues(alpha: 0.75)))),
        ]))),
      )),
    );
    return Row(children: [
      seg(3, '5', 'en cours', bg: AppPalette.sun, fg: AppPalette.ink),
      seg(2, '3', 'à traiter', bg: _dark(context) ? AppPalette.night3 : AppPalette.ink, fg: _dark(context) ? AppPalette.parchment : AppPalette.white),
      seg(2, '12', 'livrées', bg: Colors.transparent, border: Border.all(color: _muted(context).withValues(alpha: 0.5))),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;
    return Scaffold(
      extendBody: true,
      bottomNavigationBar: _nav(0),
      body: AppWall(
        child: SafeArea(
          bottom: false,
          child: ListView(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.md, AppSpacing.lg, 120), children: [
            Row(children: [
              const InitialsAvatar(name: 'Acme Studio'),
              const SizedBox(width: 12),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Bonjour', style: th.bodyMedium?.copyWith(color: _muted(context))),
                Text('Acme', style: _t(context, th.titleLarge, w: FontWeight.w800)),
              ])),
              const _RoundButton(Icons.notifications_none_rounded, dot: true),
            ]),
            const SizedBox(height: AppSpacing.lg),
            _segments(context),
            const SizedBox(height: AppSpacing.md),
            // Une seule grande carte d'action : photo en fondu + un bouton jaune.
            DecoratedBox(
              decoration: BoxDecoration(color: AppPalette.ink, borderRadius: BorderRadius.circular(AppRadii.xl)),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.xl),
                child: Stack(children: [
                  PositionedDirectional(top: 0, bottom: 0, end: 0, width: 150, child: ShaderMask(
                    shaderCallback: (r) => const LinearGradient(begin: Alignment.centerRight, end: Alignment.centerLeft, colors: [Colors.white, Colors.transparent]).createShader(r),
                    blendMode: BlendMode.dstIn,
                    child: _photo(AppImages.fashion),
                  )),
                  Padding(
                    padding: const EdgeInsets.all(AppSpacing.lg),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      SizedBox(width: 210, child: Text.rich(TextSpan(children: [
                        TextSpan(text: 'Lancez votre ', style: th.titleLarge?.copyWith(color: AppPalette.white, fontWeight: FontWeight.w300)),
                        TextSpan(text: 'prochaine production', style: th.titleLarge?.copyWith(color: AppPalette.white, fontWeight: FontWeight.w800)),
                      ]))),
                      const SizedBox(height: AppSpacing.md),
                      const Align(alignment: AlignmentDirectional.centerStart, child: SizedBox(width: 230, child: _Cta('Nouvelle production'))),
                    ]),
                  ),
                ]),
              ),
            ),
            _section(context, 'À', 'traiter'),
            DecoratedBox(
              decoration: BoxDecoration(color: _surf(context), borderRadius: BorderRadius.circular(AppRadii.lg), boxShadow: _shadow(context)),
              child: Padding(padding: const EdgeInsets.symmetric(horizontal: AppSpacing.md), child: Column(children: [
                _todoRow(context, Icons.inventory_2_outlined, 'Livraisons à valider', '2'),
                _todoRow(context, Icons.lock_outline_rounded, 'Réservation à payer', '1'),
                _todoRow(context, Icons.how_to_reg_outlined, 'Candidatures à examiner', '3', last: true),
              ])),
            ),
            const SizedBox(height: AppSpacing.lg),
            Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              _quick(context, Icons.campaign_outlined, 'Campagnes UGC'),
              _quick(context, Icons.work_outline_rounded, 'Missions'),
              _quick(context, Icons.storefront_outlined, 'Services'),
              _quick(context, Icons.request_quote_outlined, 'Devis'),
            ]),
            _section(context, 'Vos', 'favoris', action: 'Tout voir'),
            const _Favourites(),
            _section(context, 'Mes', 'productions', action: 'Tout voir'),
            DecoratedBox(
              decoration: BoxDecoration(color: _surf(context), borderRadius: BorderRadius.circular(AppRadii.lg), boxShadow: _shadow(context)),
              child: Padding(padding: const EdgeInsets.all(12), child: Row(children: [
                ClipRRect(borderRadius: BorderRadius.circular(AppRadii.md), child: SizedBox.square(dimension: 72, child: _photo(AppImages.fashion))),
                const SizedBox(width: 12),
                Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Shooting collection été', style: _t(context, th.titleSmall, w: FontWeight.w800)),
                  const SizedBox(height: 2),
                  Text('3 créateurs · livraison le 18 déc.', style: th.bodySmall?.copyWith(color: _muted(context))),
                  const SizedBox(height: 8),
                  Row(children: [
                    for (var i = 0; i < 4; i++) Expanded(child: Padding(padding: const EdgeInsetsDirectional.only(end: 4), child: DecoratedBox(decoration: BoxDecoration(color: i < 3 ? _chipOn(context) : _muted(context).withValues(alpha: 0.3), borderRadius: BorderRadius.circular(3)), child: const SizedBox(height: 5)))),
                  ]),
                ])),
              ])),
            ),
          ]),
        ),
      ),
    );
  }
}

// ───────────────────────── 3. Profil public d'un créateur ─────────────────────────

class AfterProfile extends StatelessWidget {
  const AfterProfile({super.key});

  Widget _stat(BuildContext context, String value, String label) => Expanded(
    child: Column(children: [
      Text(value, style: _t(context, Theme.of(context).textTheme.titleMedium, w: FontWeight.w800)),
      const SizedBox(height: 2),
      Text(label, style: Theme.of(context).textTheme.bodySmall?.copyWith(color: _muted(context))),
    ]),
  );

  @override
  Widget build(BuildContext context) {
    final th = Theme.of(context).textTheme;
    return Scaffold(
      body: Stack(fit: StackFit.expand, children: [
        PositionedDirectional(top: 0, start: 0, end: 0, height: 470, child: Stack(fit: StackFit.expand, children: [
          _photo(AppImages.portrait),
          const DecoratedBox(decoration: BoxDecoration(gradient: AppScrims.photoBottom)),
        ])),
        SafeArea(bottom: false, child: Padding(padding: const EdgeInsets.all(AppSpacing.md), child: Row(children: [
          const _Glass(icon: Icons.arrow_back_rounded, size: 44),
          const Spacer(),
          const _Glass(icon: Icons.ios_share_rounded, size: 44),
          const SizedBox(width: 8),
          const _Glass(icon: Icons.favorite_border, size: 44),
        ]))),
        PositionedDirectional(top: 318, start: AppSpacing.lg, end: AppSpacing.lg, child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Row(children: [_Glass(label: 'Disponible', dot: Color(0xFF3DDC84)), SizedBox(width: 8), _Glass(label: 'Top créateur')]),
          const SizedBox(height: 10),
          Row(children: [
            Text('LÉA MARTIN', style: th.headlineLarge?.copyWith(color: AppPalette.white, fontWeight: FontWeight.w800, letterSpacing: 0.5)),
            const SizedBox(width: 8),
            const Icon(Icons.verified_rounded, color: AppPalette.sun, size: 24),
          ]),
          Text('Photographe · Tunis', style: th.bodyLarge?.copyWith(color: AppPalette.white.withValues(alpha: 0.9))),
        ])),
        PositionedDirectional(top: 440, start: 0, end: 0, bottom: 0, child: DecoratedBox(
          decoration: BoxDecoration(color: _dark(context) ? AppPalette.night : AppPalette.cream, borderRadius: const BorderRadius.vertical(top: Radius.circular(AppRadii.xl))),
          child: ListView(padding: const EdgeInsets.fromLTRB(AppSpacing.lg, AppSpacing.lg, AppSpacing.lg, 130), children: [
            DecoratedBox(
              decoration: BoxDecoration(color: _surf(context), borderRadius: BorderRadius.circular(AppRadii.lg), boxShadow: _shadow(context)),
              child: Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: Row(children: [
                _stat(context, '4,9 ★', '32 avis'),
                SizedBox(height: 32, child: VerticalDivider(width: 1, color: _muted(context).withValues(alpha: 0.3))),
                _stat(context, '150–400 €', 'tarifs'),
                SizedBox(height: 32, child: VerticalDivider(width: 1, color: _muted(context).withValues(alpha: 0.3))),
                _stat(context, '5 ans', 'expérience'),
              ])),
            ),
            const SizedBox(height: AppSpacing.lg),
            const _Title('Son', 'portfolio'),
            const SizedBox(height: AppSpacing.sm),
            GridView.count(
              crossAxisCount: 3, mainAxisSpacing: 6, crossAxisSpacing: 6, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
              children: [for (final p in [_photos[1], _photos[3], _photos[4], _photos[2], _photos[6], _photos[7]]) ClipRRect(borderRadius: BorderRadius.circular(AppRadii.md), child: _photo(p))],
            ),
            const SizedBox(height: AppSpacing.lg),
            const _Title('À', 'propos'),
            const SizedBox(height: 6),
            Text('Photographe mode et produit, je raconte vos collections avec une lumière naturelle. Studio à Tunis, déplacements possibles.', style: th.bodyMedium?.copyWith(color: _muted(context))),
          ]),
        )),
        // Barre d'action : champ de message + devis (comme une barre de réponse de story).
        PositionedDirectional(bottom: 0, start: 0, end: 0, child: DecoratedBox(
          decoration: BoxDecoration(color: _surf(context), boxShadow: AppShadows.floating(Brightness.light)),
          child: SafeArea(top: false, child: Padding(padding: const EdgeInsets.all(AppSpacing.md), child: Row(children: [
            Expanded(child: DecoratedBox(
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(AppRadii.pill), border: Border.all(color: _muted(context).withValues(alpha: 0.4))),
              child: SizedBox(height: 52, child: Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [
                Expanded(child: Text('Envoyer un message', maxLines: 1, overflow: TextOverflow.ellipsis, style: th.bodyMedium?.copyWith(color: _muted(context)))),
                Icon(Icons.send_rounded, size: 20, color: _fg(context)),
              ]))),
            )),
            const SizedBox(width: 10),
            const SizedBox(width: 168, child: _Cta('Devis')),
          ]))),
        )),
      ]),
    );
  }
}
