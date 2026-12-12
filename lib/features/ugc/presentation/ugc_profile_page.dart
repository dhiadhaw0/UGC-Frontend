import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:yougc/core/errors/failure_messages.dart';
import 'package:yougc/core/forms/validators.dart';
import 'package:yougc/design_system/components/app_button.dart';
import 'package:yougc/design_system/components/app_text_field.dart';
import 'package:yougc/design_system/components/form_layout.dart';
import 'package:yougc/design_system/components/form_widgets.dart';
import 'package:yougc/design_system/components/state_views.dart';
import 'package:yougc/design_system/theme/app_theme.dart';
import 'package:yougc/design_system/tokens/app_spacing.dart';
import 'package:yougc/features/profile/domain/profile_enum_labels.dart';
import 'package:yougc/features/ugc/application/ugc_actions.dart';
import 'package:yougc/features/ugc/application/ugc_providers.dart';
import 'package:yougc/features/ugc/domain/ugc_labels.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

/// Profil UGC du créateur : réseau principal, audience, tarif par vidéo,
/// catégories. Le palier (nano, micro…) et les scores sont calculés par le
/// serveur : l'écran les affiche, sans jamais les saisir.
class UgcProfilePage extends ConsumerWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context);
    final profile = ref.watch(ugcProfileProvider);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.ugcProfileTitle)),
      body: AsyncValueView<UgcProfileView?>(
        value: profile,
        onRetry: () => ref.invalidate(ugcProfileProvider),
        errorMessage: (e) => errorMessageOf(l10n, e),
        data: (view) => _ProfileForm(
          key: const ValueKey('ugc-profile-form'),
          profile: view,
        ),
      ),
    );
  }
}

class _ProfileForm extends ConsumerStatefulWidget {
  const new({required this.profile, super.key});

  final UgcProfileView? profile;

  @override
  ConsumerState<_ProfileForm> createState() => _ProfileFormState();
}

class _ProfileFormState extends ConsumerState<_ProfileForm> {
  late final TextEditingController _handle = TextEditingController(
    text: widget.profile?.handle ?? '',
  );
  late final TextEditingController _views = TextEditingController(
    text: widget.profile?.avgViews?.toString() ?? '',
  );
  late final TextEditingController _engagement = TextEditingController(
    text: _percentText(widget.profile?.engagementRate),
  );
  late final TextEditingController _frequency = TextEditingController(
    text: widget.profile?.postingFrequency?.toString() ?? '',
  );
  late final TextEditingController _price = TextEditingController(
    text: widget.profile?.pricePerVideo?.toString() ?? '',
  );
  late SocialPlatform _platform =
      widget.profile?.platform ?? SocialPlatform.INSTAGRAM;
  late bool _gifted = widget.profile?.acceptsGifted ?? true;
  late bool _paid = widget.profile?.acceptsPaid ?? true;
  late final Set<String> _categories = {
    for (final c in widget.profile?.categories ?? const <NamedRef>[]) ?c.id,
  };
  late final Set<String> _tags = {
    for (final t in widget.profile?.tags ?? const <TagView>[]) ?t.id,
  };
  bool _checked = false;
  bool _saved = false;

  /// `0.045` → `4.5` : le serveur stocke un taux entre 0 et 1, on le saisit en %.
  static String _percentText(num? rate) =>
      rate == null ? '' : (rate * 100).toString();

  @override
  void dispose() {
    for (final c in [_handle, _views, _engagement, _frequency, _price]) {
      c.dispose();
    }
    super.dispose();
  }

  int? get _viewsValue => int.tryParse(_views.text.trim());

  /// Taux entre 0 et 1 à partir du pourcentage saisi (jamais de l'argent).
  num? get _engagementValue {
    final percent = FormValidators.parseMoney(_engagement.text);
    if (percent == null || percent < 0 || percent > 100) return null;
    return percent / 100;
  }

  num? get _frequencyValue {
    final text = _frequency.text.trim();
    if (text.isEmpty) return null;
    return FormValidators.parseMoney(text);
  }

  num? get _priceValue => FormValidators.parseMoney(_price.text);

  bool get _frequencyOk =>
      _frequency.text.trim().isEmpty ||
      (_frequencyValue != null && _frequencyValue! <= 100);

  bool get _valid =>
      _handle.text.trim().isNotEmpty &&
      _viewsValue != null &&
      _viewsValue! >= 0 &&
      _engagementValue != null &&
      _priceValue != null &&
      _frequencyOk;

  Future<void> _save() async {
    setState(() {
      _checked = true;
      _saved = false;
    });
    if (!_valid) return;
    final ok = await ref
        .read(ugcProfileControllerProvider.notifier)
        .save(
          UgcProfileUpdate(
            handle: _handle.text.trim().replaceFirst(RegExp('^@'), ''),
            platform: _platform,
            avgViews: _viewsValue!,
            engagementRate: _engagementValue!,
            postingFrequency: _frequencyValue,
            pricePerVideo: _priceValue!,
            acceptsGifted: _gifted,
            acceptsPaid: _paid,
            categoryIds: _categories.toList(),
            tagIds: _tags.toList(),
          ),
        );
    if (mounted) setState(() => _saved = ok);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final locale = Localizations.localeOf(context).toString();
    final action = ref.watch(ugcProfileControllerProvider);
    final taxonomy = ref.watch(taxonomyProvider).value;
    final categories = taxonomy?.categories ?? const <NamedRef>[];
    final tags = [
      for (final t in taxonomy?.tags ?? const <TagView>[])
        if (t.id != null && t.value != null) t,
    ];
    final profile = widget.profile;
    final number = NumberFormat.decimalPattern(locale);

    String? error(bool bad) => _checked && bad ? l10n.fieldInvalid : null;

    return FormLayout(
      header: Padding(
        padding: const EdgeInsets.only(bottom: AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(l10n.ugcProfileIntro),
            if (profile?.tier != null) ...[
              const SizedBox(height: AppSpacing.lg),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(AppSpacing.lg),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        l10n.ugcProfileTier(
                          creatorTierLabel(l10n, profile!.tier!),
                        ),
                        style: context.text.titleSmall,
                      ),
                      if (profile.performanceScore != null)
                        Text(
                          l10n.ugcProfileScore(
                            number.format(profile.performanceScore),
                          ),
                        ),
                      if (profile.reliabilityScore != null)
                        Text(
                          l10n.ugcProfileReliability(
                            number.format(profile.reliabilityScore),
                          ),
                        ),
                      if (profile.deliveryTimeDays != null)
                        Text(
                          l10n.ugcProfileDeliveryDays(
                            profile.deliveryTimeDays!,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
      footer: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          FailureBanner(failure: action.failure),
          if (_saved && action.failure == null)
            SuccessBanner(message: l10n.ugcProfileSaved),
          const SizedBox(height: AppSpacing.sm),
          AppButton(
            label: l10n.ugcSave,
            expand: true,
            isLoading: action.isSubmitting,
            onPressed: () => unawaited(_save()),
          ),
        ],
      ),
      children: [
        FormSection(
          title: l10n.ugcSectionAudience,
          icon: Icons.groups_outlined,
          children: [
            Wrap(
              spacing: AppSpacing.sm,
              children: [
                for (final p in const [
                  SocialPlatform.INSTAGRAM,
                  SocialPlatform.TIKTOK,
                  SocialPlatform.YOUTUBE,
                ])
                  ChoiceChip(
                    label: Text(socialPlatformLabel(p)),
                    selected: _platform == p,
                    onSelected: (_) => setState(() => _platform = p),
                  ),
              ],
            ),
            AppTextField(
              label: l10n.ugcProfileHandle,
              controller: _handle,
              maxLength: 100,
              errorText: _checked && _handle.text.trim().isEmpty
                  ? l10n.fieldRequired
                  : null,
            ),
            AppTextField(
              label: l10n.ugcProfileAvgViews,
              controller: _views,
              keyboardType: TextInputType.number,
              errorText: error(_viewsValue == null || _viewsValue! < 0),
            ),
            AppTextField(
              label: l10n.ugcProfileEngagement,
              controller: _engagement,
              helperText: l10n.ugcProfileEngagementHint,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              errorText: error(_engagementValue == null),
            ),
            AppTextField(
              label: l10n.ugcProfileFrequency,
              controller: _frequency,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              errorText: error(!_frequencyOk),
            ),
          ],
        ),
        FormSection(
          title: l10n.ugcSectionOffer,
          icon: Icons.sell_outlined,
          children: [
            AppTextField(
              label: l10n.ugcProfilePrice,
              controller: _price,
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              errorText: error(_priceValue == null),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.ugcProfileAcceptsPaid),
              value: _paid,
              onChanged: (v) => setState(() => _paid = v),
            ),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.ugcProfileAcceptsGifted),
              subtitle: Text(l10n.ugcProfileAcceptsGiftedHint),
              value: _gifted,
              onChanged: (v) => setState(() => _gifted = v),
            ),
          ],
        ),
        if (categories.isNotEmpty || tags.isNotEmpty)
          FormSection(
            title: l10n.ugcSectionTopics,
            icon: Icons.interests_outlined,
            children: [
              if (categories.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      l10n.ugcProfileCategories,
                      style: context.text.titleSmall,
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        for (final c in categories)
                          if (c.id != null)
                            FilterChip(
                              label: Text(c.name ?? ''),
                              selected: _categories.contains(c.id),
                              onSelected: (on) => setState(() {
                                if (on && _categories.length < 5) {
                                  _categories.add(c.id!);
                                } else {
                                  _categories.remove(c.id);
                                }
                              }),
                            ),
                      ],
                    ),
                  ],
                ),
              if (tags.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(l10n.ugcProfileTags, style: context.text.titleSmall),
                    const SizedBox(height: AppSpacing.sm),
                    Wrap(
                      spacing: AppSpacing.sm,
                      children: [
                        for (final t in tags)
                          FilterChip(
                            label: Text(t.value!),
                            selected: _tags.contains(t.id),
                            onSelected: (on) => setState(() {
                              if (on && _tags.length < 15) {
                                _tags.add(t.id!);
                              } else {
                                _tags.remove(t.id);
                              }
                            }),
                          ),
                      ],
                    ),
                  ],
                ),
            ],
          ),
      ],
    );
  }
}
