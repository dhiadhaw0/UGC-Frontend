import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:yougc/features/profile/domain/creative_role_label.dart';
import 'package:yougc/l10n/gen/app_localizations.dart';
import 'package:yougc_api/yougc_api.dart';

void main() {
  for (final locale in const [Locale('fr'), Locale('en'), Locale('ar')]) {
    test('chaque métier a son propre libellé (${locale.languageCode})', () {
      final l10n = lookupAppLocalizations(locale);
      final unknown = creativeRoleLabel(
        l10n,
        CreativeRole.unknownDefaultOpenApi,
      );
      final labels = <String>{};
      for (final role in selectableCreativeRoles) {
        final label = creativeRoleLabel(l10n, role);
        expect(label, isNotEmpty, reason: '$role');
        expect(label, isNot(unknown), reason: '$role');
        expect(labels.add(label), isTrue, reason: 'doublon : $label');
      }
    });
  }

  test('les huit métiers de conseil et de marketing sont proposés', () {
    expect(
      selectableCreativeRoles,
      containsAll(const [
        CreativeRole.MARKETING_STRATEGIST,
        CreativeRole.COMMUNITY_MANAGER,
        CreativeRole.COPYWRITER,
        CreativeRole.GRAPHIC_DESIGNER,
        CreativeRole.MOTION_DESIGNER,
        CreativeRole.SEO_SPECIALIST,
        CreativeRole.PAID_ADS,
        CreativeRole.PR_INFLUENCE,
      ]),
    );
    expect(selectableCreativeRoles, hasLength(19));
  });
}
