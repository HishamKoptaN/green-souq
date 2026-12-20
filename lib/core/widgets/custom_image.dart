import 'dart:convert';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../theme/extensions/theme_ext.dart';

class CustomImage extends StatelessWidget {
  final String? path;
  final double? width;
  final double? height;
  final BoxFit fit;
  final Widget? placeholder;
  const CustomImage({
    super.key,
    required this.path,
    this.width,
    this.height,
    this.fit = .cover,
    this.placeholder,
  });

  @override
  Widget build(BuildContext context) {
    if (path == null || path!.isEmpty) {
      return placeholder ?? _buildPlaceholder(context);
    }
    if (path!.startsWith('data:')) {
      // معاينة صورة مختارة محليًا من بايتاتها (Data URL على الويب).
      final commaIndex = path!.indexOf(',');
      if (commaIndex > 0 &&
          path!.substring(0, commaIndex).contains(';base64')) {
        try {
          return Image.memory(
            base64Decode(path!.substring(commaIndex + 1)),
            width: width,
            height: height,
            fit: fit,
            errorBuilder: (_, _, _) {
              return placeholder ?? _buildPlaceholder(context);
            },
          );
        } catch (_) {
          return placeholder ?? _buildPlaceholder(context);
        }
      }
      return placeholder ?? _buildPlaceholder(context);
    }
    if (path!.startsWith('blob:')) {
      // معاينة الصورة المختارة على الويب قبل رفعها (blob URL).
      return Image.network(
        path!,
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, _, _) {
          return placeholder ?? _buildPlaceholder(context);
        },
      );
    }
    if (path!.startsWith('file://') || !path!.startsWith('http')) {
      final cleanPath = path!.replaceFirst('file://', '');
      return Image.file(
        File(cleanPath),
        width: width,
        height: height,
        fit: fit,
        errorBuilder: (_, _, _) {
          return placeholder ?? _buildPlaceholder(context);
        },
      );
    }
    return CachedNetworkImage(
      imageUrl: path!,
      width: width,
      height: height,
      fit: fit,
      placeholder: (_, _) {
        return placeholder ?? _buildPlaceholder(context);
      },
      errorWidget: (_, _, _) {
        return placeholder ?? _buildPlaceholder(context);
      },
    );
  }

  Widget _buildPlaceholder(BuildContext context) {
    return Icon(
      Icons.image,
      size: 30.r,
      color: context.colorScheme.onPrimaryContainer,
    );
  }
}
