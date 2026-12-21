import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/forms/translated_text.dart';
import 'green_info_data.dart';

class GreenInfoView extends StatefulWidget {
  static const String routeName = 'green-info';
  const GreenInfoView({super.key});

  @override
  State<GreenInfoView> createState() => _GreenInfoViewState();
}

class _GreenInfoViewState extends State<GreenInfoView> {
  String _query = '';
  String _category = 'الكل';

  @override
  Widget build(BuildContext context) {
    final categories = ['الكل', ...{for (final i in greenInfoItems) i.category}];
    final items = greenInfoItems.where((i) {
      final matchCat = _category == 'الكل' || i.category == _category;
      final q = _query.trim();
      final matchQ = q.isEmpty || i.name.contains(q) || i.category.contains(q) || i.notes.contains(q);
      return matchCat && matchQ;
    }).toList();

    return Scaffold(
      appBar: AppBar(title: const TrText('معلومات السوق الأخضر')),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(12.w, 12.h, 12.w, 8.h),
            child: TextField(
              decoration: const InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'ابحث عن صنف أو معلومة...'),
              onChanged: (v) => setState(() => _query = v),
            ),
          ),
          SizedBox(
            height: 42.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: 12.w),
              itemCount: categories.length,
              separatorBuilder: (_, __) => SizedBox(width: 8.w),
              itemBuilder: (context, index) {
                final c = categories[index];
                final selected = c == _category;
                return ChoiceChip(label: Text(c), selected: selected, onSelected: (_) => setState(() => _category = c));
              },
            ),
          ),
          SizedBox(height: 8.h),
          Expanded(
            child: ListView.separated(
              padding: EdgeInsets.all(12.r),
              itemCount: items.length,
              separatorBuilder: (_, __) => SizedBox(height: 8.h),
              itemBuilder: (context, index) => _InfoCard(item: items[index]),
            ),
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  const _InfoCard({required this.item});
  final GreenInfoItem item;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(children: [
              Expanded(child: Text(item.name, style: theme.textTheme.titleMedium)),
              Chip(label: Text(item.category)),
            ]),
            SizedBox(height: 6.h),
            Text('ميعاد الزراعة: ${item.bestSeason}', style: theme.textTheme.bodyMedium),
            SizedBox(height: 4.h),
            Text('الري: ${item.watering}', style: theme.textTheme.bodyMedium),
            SizedBox(height: 4.h),
            Text(item.notes, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}