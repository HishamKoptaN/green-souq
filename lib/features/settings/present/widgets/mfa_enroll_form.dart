import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/extensions/theme_ext.dart';

/// نموذج تسجيل مفتاح TOTP وإدخال الرمز لتفعيل التحقق بخطوتين.
class MfaEnrollForm extends StatelessWidget {
  const MfaEnrollForm({
    super.key,
    required this.secret,
    required this.controller,
    required this.busy,
    required this.onEnroll,
    required this.onCopy,
  });

  final TotpSecret secret;
  final TextEditingController controller;
  final bool busy;
  final VoidCallback onEnroll;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Text(
          'أضف هذا المفتاح إلى تطبيق المصادقة ثم أدخل الرمز:',
          style: context.textTheme.bodyLarge,
        ),
        SizedBox(height: 12.h),
        SelectableText(
          secret.secretKey,
          style: context.textTheme.titleMedium?.copyWith(fontWeight: .bold),
        ),
        IconButton(
          onPressed: onCopy,
          icon: const Icon(Icons.copy_all),
          tooltip: 'نسخ المفتاح',
        ),
        SizedBox(height: 12.h),
        TextField(
          controller: controller,
          keyboardType: .number,
          maxLength: 6,
          decoration: const InputDecoration(labelText: 'الرمز من تطبيق المصادقة'),
        ),
        SizedBox(height: 12.h),
        FilledButton(
          onPressed: busy ? null : onEnroll,
          child: const Text('تفعيل التحقق بخطوتين'),
        ),
      ],
    );
  }
}
