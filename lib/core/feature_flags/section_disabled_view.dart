import 'package:material_ui/material_ui.dart';

import '../widgets/forms/translated_text.dart';

/// شاشة تظهر عند محاولة فتح قسم عطّله المدير من لوحة التحكم.
class SectionDisabledView extends StatelessWidget {
  const SectionDisabledView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const TrText('القسم غير متاح')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.construction_outlined,
                size: 56,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(height: 16),
              const TrText(
                'هذا القسم موقوف مؤقتًا للصيانة، وسيعود قريبًا.',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
