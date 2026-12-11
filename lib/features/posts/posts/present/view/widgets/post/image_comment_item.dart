import 'package:material_ui/material_ui.dart';
import 'package:green/core/widgets/custom_image.dart';

import '../../../../../../../core/theme/extensions/theme_ext.dart';
import '../../../../../../../core/widgets/custom_avater_placholder.dart';

class ImageCommentItem extends StatelessWidget {
  const ImageCommentItem({
    super.key,
    required this.profileImage,
    this.isfirst = false,
  });

  final String profileImage;
  final bool isfirst;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      radius: 15,
      backgroundColor: context.colorScheme.surface,
      child: CircleAvatar(
        radius: isfirst ? 15 : 13,
        child: CustomImage(
          path: profileImage,
          fit: .cover,
          placeholder: CustomAvatarPlaceholder(),
        ),
      ),
    );
  }
}
