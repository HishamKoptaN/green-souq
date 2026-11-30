import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/theme/extensions/theme_ext.dart';

/// تبويب «المنتجات» للمزارعين لحين إطلاق نظام المنتجات.
class ProductsComingSoonView extends StatelessWidget {
  const ProductsComingSoonView({super.key});
  static const String routeName = 'products-coming-soon';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('المنتجات')),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Icon(
              LucideIcons.leaf,
              size: 56.r,
              color: context.colorScheme.primary,
            ),
            SizedBox(height: 16.h),
            Text(
              'نظام المنتجات قيد التجهيز',
              style: context.textTheme.titleLarge?.copyWith(
                fontWeight: .bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'قريباً بشكل مباشر من السوق الأخضر',
              style: context.textTheme.bodyMedium?.copyWith(
                color: context.colorScheme.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
