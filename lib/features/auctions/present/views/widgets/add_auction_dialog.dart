import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../core/widgets/forms/translated_text.dart';
import '../../bloc/auctions_bloc.dart';

class AddAuctionDialog extends StatefulWidget {
  const AddAuctionDialog({super.key, required this.cubit});
  final AuctionsCubit cubit;
  @override
  State<AddAuctionDialog> createState() => _AddAuctionDialogState();
}

class _AddAuctionDialogState extends State<AddAuctionDialog> {
  final _title = TextEditingController();
  final _desc = TextEditingController();
  final _price = TextEditingController();
  bool _saving = false;

  @override
  void dispose() {
    _title.dispose(); _desc.dispose(); _price.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      title: const TrText('فتح مزاد جديد'),
      content: SingleChildScrollView(
        child: Column(mainAxisSize: .min, children: [
          TextField(controller: _title, decoration: const InputDecoration(labelText: 'اسم المنتج/المحصول')),
          SizedBox(height: 12.h),
          TextField(controller: _desc, maxLines: 3, decoration: const InputDecoration(labelText: 'التفاصيل')),
          SizedBox(height: 12.h),
          TextField(controller: _price, keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'سعر البداية')),
        ]),
      ),
      actions: [
        TextButton(onPressed: _saving ? null : () => Navigator.pop(context), child: const TrText('إلغاء')),
        FilledButton(
          onPressed: _saving ? null : _submit,
          child: _saving ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : const TrText('فتح المزاد'),
        ),
      ],
    );
  }

  Future<void> _submit() async {
    final title = _title.text.trim();
    final price = double.tryParse(_price.text.trim()) ?? 0;
    if (title.isEmpty || price <= 0) return;
    setState(() => _saving = true);
    final ok = await widget.cubit.createAuction(
      title: title, description: _desc.text.trim(), startPrice: price);
    if (!mounted) return;
    Navigator.pop(context);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: TrText(ok ? 'تم فتح المزاد' : 'تعذر فتح المزاد')));
  }
}

