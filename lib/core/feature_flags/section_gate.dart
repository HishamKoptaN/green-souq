import 'package:flutter/widgets.dart';

import 'feature_flags_service.dart';

/// يعرض [child] فقط عندما يكون القسم مفعّلًا في لوحة التحكم.
class SectionGate extends StatelessWidget {
  const SectionGate({super.key, required this.flagKey, required this.child});

  final String flagKey;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Map<String, bool>>(
      valueListenable: FeatureFlagsService.instance.flagsNotifier,
      builder: (context, flags, _) {
        return flags[flagKey] == false ? const SizedBox.shrink() : child;
      },
    );
  }
}
