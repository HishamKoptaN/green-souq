import 'package:material_ui/material_ui.dart';

abstract class GlobalVariable {
  static final GlobalKey<NavigatorState> navState = GlobalKey<NavigatorState>();
  static BuildContext? get currentContext {
    return navState.currentContext;
  }

  GlobalVariable._();
}
