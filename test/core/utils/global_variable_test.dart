import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:green/core/utils/global_variable.dart';

void main() {
  testWidgets('currentContext follows the navigator key', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        navigatorKey: GlobalVariable.navState,
        home: const Scaffold(body: Text('home')),
      ),
    );

    expect(GlobalVariable.navState.currentState, isNotNull);
    expect(GlobalVariable.currentContext, isNotNull);
  });
}
