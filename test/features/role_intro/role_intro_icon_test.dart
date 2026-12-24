import 'package:flutter_test/flutter_test.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:green/features/role_intro/domain/entities/role_intro_benefit.dart';
import 'package:green/features/role_intro/present/views/widgets/role_intro_icon.dart';

void main() {
  test('iconFor maps role intro icons to FontAwesome icons', () {
    expect(iconFor(RoleIntroIcon.store), FontAwesomeIcons.store);
    expect(iconFor(RoleIntroIcon.chart), FontAwesomeIcons.chartLine);
    expect(iconFor(RoleIntroIcon.profile), FontAwesomeIcons.userTie);

    for (final icon in RoleIntroIcon.values) {
      expect(iconFor(icon), isA<FaIconData>());
    }
  });
}
