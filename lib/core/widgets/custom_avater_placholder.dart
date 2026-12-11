import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/extensions/theme_ext.dart';

class CustomAvatarPlaceholder extends StatelessWidget {
  const CustomAvatarPlaceholder({super.key});

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.person_rounded,
      size: 30.r,
      color: context.colorScheme.onPrimaryContainer,
    );
  }
}
