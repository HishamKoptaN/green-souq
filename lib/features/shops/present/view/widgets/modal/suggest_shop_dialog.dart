import 'package:error_handler/error_handler.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:green/core/di/dependency_injection.dart';
import 'package:green/core/widgets/feedback/app_snackbar.dart';
import 'package:green/features/location/present/bloc/location_bloc.dart';
import 'package:green/features/shops/domain/usecases/shops_use_cases.dart';
import 'package:latlong2/latlong.dart';

/// يسمح لأي مستخدم بإضافة موقع محل قبل تسجيل صاحبه.
class SuggestShopDialog extends StatefulWidget {
  const SuggestShopDialog({super.key});

  @override
  State<SuggestShopDialog> createState() => _SuggestShopDialogState();
}

class _SuggestShopDialogState extends State<SuggestShopDialog> {
  final _name = TextEditingController();
  final _phone = TextEditingController();
  final _address = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    if (_name.text.trim().isEmpty || _phone.text.trim().isEmpty) {
      context.showErrorSnackBar(title: 'الاسم ورقم التواصل مطلوبان');
      return;
    }
    setState(() => _saving = true);
    final point = getIt<LocationBloc>().state.maybeMap(
      loaded: (st) => st.selectedPoint,
      orElse: () => const LatLng(29.70, 31.260),
    );
    final result = await getIt<ShopsUseCases>().suggestShop(
      body: {
        'name': _name.text.trim(),
        'phone': _phone.text.trim(),
        'address': _address.text.trim(),
        'latitude': point.latitude,
        'longitude': point.longitude,
      },
    );
    if (!mounted) {
      return;
    }
    setState(() => _saving = false);
    result.when(
      success: (_) {
        Navigator.pop(context);
        context.showSuccessSnackBar(title: 'تم إرسال موقع المحل للمراجعة');
      },
      failure: (info) {
        context.showErrorSnackBar(title: info.message);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('إضافة موقع محل'),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: .min,
          children: [
            TextField(
              controller: _name,
              decoration: const InputDecoration(labelText: 'اسم المحل'),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: _phone,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(labelText: 'رقم التواصل'),
            ),
            SizedBox(height: 12.h),
            TextField(
              controller: _address,
              decoration: const InputDecoration(labelText: 'العنوان (اختياري)'),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text('إلغاء'),
        ),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: const Text('إرسال'),
        ),
      ],
    );
  }
}
