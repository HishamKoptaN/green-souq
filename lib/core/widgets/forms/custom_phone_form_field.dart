import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gap/gap.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/extensions/theme_ext.dart';
import 'custom_text_form_header.dart';
import 'phone_number.dart';

export 'phone_number.dart';

/// حقل إدخال رقم هاتف مع منتقي رمز دولة، مبني على material_ui فقط
/// (بدون اعتماد IntlPhoneField) ليظهر بوضوح في شجرة الوصول والاختبارات.
class PhoneNumberField extends StatefulWidget {
  const PhoneNumberField({
    super.key,
    this.controller,
    this.initialValue,
    required this.onChanged,
    this.decoration,
  });

  final TextEditingController? controller;
  final String? initialValue;
  final void Function(PhoneNumber)? onChanged;
  final InputDecoration? decoration;

  @override
  State<PhoneNumberField> createState() => _PhoneNumberFieldState();
}

class _PhoneNumberFieldState extends State<PhoneNumberField> {
  late final TextEditingController _controller;
  late PhoneCountry _country;
  bool _settingText = false;

  @override
  void initState() {
    super.initState();
    _controller = widget.controller ?? TextEditingController();
    final parsed = _parseInitial(widget.initialValue ?? _controller.text);
    _country = parsed.$1;
    if (_controller.text != parsed.$2) {
      _settingText = true;
      _controller.text = parsed.$2;
      _settingText = false;
    }
    _controller.addListener(_emit);
    if (parsed.$2.isNotEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _emit());
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_emit);
    if (widget.controller == null) {
      _controller.dispose();
    }
    super.dispose();
  }

  (PhoneCountry, String) _parseInitial(String raw) {
    var value = raw.replaceAll(RegExp(r'[\s-]'), '');
    if (value.startsWith('+')) {
      final sorted = [...phoneCountries]
        ..sort((a, b) => b.dialCode.length.compareTo(a.dialCode.length));
      for (final country in sorted) {
        if (value.startsWith(country.dialCode)) {
          return (country, value.substring(country.dialCode.length));
        }
      }
      value = value.substring(1);
    }
    if (value.startsWith('0')) {
      value = value.substring(1);
    }
    return (defaultPhoneCountry, value);
  }

  void _emit() {
    if (_settingText) return;
    final digits = _controller.text.replaceAll(RegExp(r'^0+'), '');
    widget.onChanged?.call(
      PhoneNumber(
        countryCode: _country.dialCode,
        number: digits,
        countryISOCode: _country.isoCode,
      ),
    );
  }

  Future<void> _pickCountry() async {
    final picked = await showDialog<PhoneCountry>(
      context: context,
      builder: (_) => _CountryPickerDialog(selected: _country),
    );
    if (picked == null || !mounted) return;
    setState(() => _country = picked);
    _emit();
  }

  InputDecoration _defaultDecoration(BuildContext context) {
    return InputDecoration(
      filled: true,
      fillColor: context.colorScheme.surfaceContainerLow,
      hintText: '11 1234 5678',
      suffixIcon: const Icon(Icons.phone_iphone_outlined),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide.none,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        InkWell(
          onTap: _pickCountry,
          borderRadius: BorderRadius.circular(8.r),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 8.h),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(_country.dialCode, style: context.textTheme.titleSmall),
                Icon(
                  Icons.arrow_drop_down,
                  size: 20.r,
                  color: context.colorScheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
        ),
        Gap(4.w),
        Expanded(
          child: TextFormField(
            controller: _controller,
            keyboardType: TextInputType.phone,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            textAlign: TextAlign.right,
            decoration: widget.decoration ?? _defaultDecoration(context),
          ),
        ),
      ],
    );
  }
}

class _CountryPickerDialog extends StatefulWidget {
  const _CountryPickerDialog({required this.selected});

  final PhoneCountry selected;

  @override
  State<_CountryPickerDialog> createState() => _CountryPickerDialogState();
}

class _CountryPickerDialogState extends State<_CountryPickerDialog> {
  String _query = '';

  List<PhoneCountry> get _filtered => phoneCountries
      .where(
        (c) =>
            c.nameAr.contains(_query) ||
            c.nameEn.toLowerCase().contains(_query.toLowerCase()) ||
            c.dialCode.contains(_query),
      )
      .toList();

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const Text('اختر رمز الدولة'),
      content: SizedBox(
        width: 320.w,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              autofocus: true,
              decoration: const InputDecoration(
                hintText: 'ابحث عن دولة أو رمز...',
                prefixIcon: Icon(Icons.search),
              ),
              onChanged: (v) => setState(() => _query = v.trim()),
            ),
            Gap(8.h),
            Flexible(
              child: ListView.builder(
                shrinkWrap: true,
                itemCount: _filtered.length,
                itemBuilder: (context, index) {
                  final country = _filtered[index];
                  final isSelected = country.isoCode == widget.selected.isoCode;
                  return ListTile(
                    leading: Icon(
                      isSelected ? Icons.check_circle : Icons.circle_outlined,
                      color: isSelected
                          ? context.colorScheme.primary
                          : context.colorScheme.onSurfaceVariant,
                    ),
                    title: Text(country.nameAr),
                    subtitle: Text(country.nameEn),
                    trailing: Text(country.dialCode),
                    onTap: () => Navigator.of(context).pop(country),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(),
          child: const Text('إلغاء'),
        ),
      ],
    );
  }
}

/// حقل هاتف مع عنوان، بنفس واجهة المستدعين القدامى.
class CustomPhoneFormField extends StatelessWidget {
  const CustomPhoneFormField({
    super.key,
    this.initialValue,
    required this.onChanged,
    required this.labelText,
    required this.isRequired,
  });

  final String? initialValue;
  final void Function(PhoneNumber)? onChanged;
  final String labelText;
  final bool isRequired;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomTextFormHeader(
          labelText: labelText,
          tag: isRequired ? 'مطلوب' : null,
        ),
        Directionality(
          textDirection: .ltr,
          child: PhoneNumberField(
            initialValue: initialValue,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}
