import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../../../../../../core/config/supabase_config.dart';
import '../../../../../../core/widgets/forms/translated_text.dart';
import '../../../domain/entities/auction_entity.dart';

class AuctionTile extends StatelessWidget {
  const AuctionTile({super.key, required this.auction, required this.onBid, required this.onClose});
  final AuctionEntity auction;
  final Future<bool> Function(double amount) onBid;
  final Future<bool> Function() onClose;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isOwner = SupabaseConfig.currentUserId == auction.ownerId;
    return Card(
      child: Padding(
        padding: EdgeInsets.all(12.r),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(child: TrText(auction.title, style: theme.textTheme.titleMedium)),
                if (isOwner) ...[
                  Padding(
                    padding: EdgeInsetsDirectional.only(end: 6.w),
                    child: const TrText('مزادي'),
                  ),
                ],
                _StatusChip(isOpen: auction.isOpen),
              ],
            ),
            if (auction.description.isNotEmpty) ...[
              SizedBox(height: 6.h),
              TrText(auction.description, style: theme.textTheme.bodyMedium),
            ],
            SizedBox(height: 8.h),
            TrText('السعر الحالي: ${auction.currentPrice.toStringAsFixed(0)}',
                style: theme.textTheme.labelLarge),
            if (auction.createdAt != null) ...[
              SizedBox(height: 4.h),
              TrText('تاريخ العرض: ${_fmtDate(auction.createdAt!)}', style: theme.textTheme.bodySmall),
            ],
            if (auction.isOpen) ...[
              SizedBox(height: 8.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (isOwner)
                    TextButton(onPressed: () => _close(context), child: const TrText('إغلاق المزاد')),
                  if (!isOwner) ...[
                    SizedBox(width: 8.w),
                    FilledButton.tonal(onPressed: () => _bid(context), child: const TrText('قدّم عرض')),
                  ],
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  Future<void> _close(BuildContext context) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const TrText('إغلاق المزاد'),
        content: const TrText('هل تريد إغلاق هذا المزاد؟'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: const TrText('إلغاء')),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: const TrText('إغلاق')),
        ],
      ),
    );
    if (confirm != true || !context.mounted) return;
    final ok = await onClose();
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: TrText(ok ? 'تم إغلاق المزاد' : 'تعذر إغلاق المزاد')));
  }

  String _fmtDate(DateTime d) {
    final local = d.toLocal();
    return '${local.year}-${local.month.toString().padLeft(2, '0')}-${local.day.toString().padLeft(2, '0')}';
  }

  Future<void> _bid(BuildContext context) async {
    final controller = TextEditingController(text: (auction.currentPrice + 1).toStringAsFixed(0));
    String? error;
    final amount = await showDialog<double>(
      context: context,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setLocal) => AlertDialog(
          title: const TrText('قدّم عرض'),
          content: TextField(
            controller: controller,
            keyboardType: TextInputType.number,
            decoration: InputDecoration(labelText: 'قيمة العرض', errorText: error),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx), child: const TrText('إلغاء')),
            FilledButton(
              onPressed: () {
                final v = double.tryParse(controller.text.trim());
                if (v == null || v <= auction.currentPrice) {
                  setLocal(() => error = 'أدخل مبلغاً أكبر من السعر الحالي');
                  return;
                }
                Navigator.pop(ctx, v);
              },
              child: const TrText('تأكيد'),
            ),
          ],
        ),
      ),
    );
    controller.dispose();
    if (amount == null || !context.mounted) return;
    final ok = await onBid(amount);
    if (!context.mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: TrText(ok ? 'تم تقديم العرض' : 'تعذر تقديم العرض')));
  }
}

class _StatusChip extends StatelessWidget {
  const _StatusChip({required this.isOpen});
  final bool isOpen;
  @override
  Widget build(BuildContext context) {
    final color = isOpen ? Colors.green : Colors.grey;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(8.r)),
      child: TrText(isOpen ? 'مفتوح' : 'مغلق', style: TextStyle(color: color)),
    );
  }
}
