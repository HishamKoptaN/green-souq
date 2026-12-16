import 'package:material_ui/material_ui.dart';
import 'package:go_router/go_router.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../features/products/present/view/products_coming_soon_view.dart';
import '../service_tile.dart';

/// بلاطة تفتح قسم المنتجات من قائمة الدراج.
class ProductsTile extends StatelessWidget {
  const ProductsTile({super.key});

  @override
  Widget build(BuildContext context) {
    return ServiceTile(
      icon: LucideIcons.leaf,
      title: 'المنتجات',
      onTap: () {
        Navigator.of(context).pop();
        context.go('/${ProductsComingSoonView.routeName}');
      },
    );
  }
}
