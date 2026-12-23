import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/responsive/app_breakpoints.dart';
import 'package:green/core/responsive/device_helper.dart';
import 'package:green/core/responsive/responsive_extensions.dart';

Widget probe(Size size, void Function(BuildContext context) onBuild) {
  return MediaQuery(
    data: MediaQueryData(size: size),
    child: Builder(
      builder: (context) {
        onBuild(context);
        return const SizedBox();
      },
    ),
  );
}

void main() {
  testWidgets('classifies mobile widths', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(probe(const Size(375, 812), (c) => ctx = c));

    expect(ctx.deviceType, DeviceType.mobile);
    expect(ctx.isMobile, isTrue);
    expect(ctx.isTablet, isFalse);
    expect(ctx.isDesktop, isFalse);
  });

  testWidgets('classifies tablet widths at the breakpoint', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      probe(const Size(Breakpoints.tabletMin, 900), (c) => ctx = c),
    );

    expect(ctx.deviceType, DeviceType.tablet);
    expect(ctx.isTablet, isTrue);
  });

  testWidgets('classifies desktop widths at the breakpoint', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(
      probe(const Size(Breakpoints.desktopMin, 900), (c) => ctx = c),
    );

    expect(ctx.deviceType, DeviceType.desktop);
    expect(ctx.isDesktop, isTrue);
  });

  testWidgets('responsive picks the value for the current device', (
    tester,
  ) async {
    late BuildContext ctx;
    await tester.pumpWidget(probe(const Size(375, 812), (c) => ctx = c));

    expect(
      ctx.responsive(mobile: 'm', tablet: 't', desktop: 'd'),
      'm',
    );
  });

  testWidgets('detects orientation helpers', (tester) async {
    late BuildContext ctx;
    await tester.pumpWidget(probe(const Size(812, 375), (c) => ctx = c));

    expect(isLandscape(ctx), isTrue);
    expect(isPortrait(ctx), isFalse);
  });
}
