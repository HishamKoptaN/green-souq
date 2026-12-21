import 'package:material_ui/material_ui.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../../../core/config/supabase_config.dart';
import '../../../../core/widgets/forms/translated_text.dart';
import '../../data/ask_green_souq_data_source.dart';

class AskGreenSouqView extends StatefulWidget {
  static const String routeName = 'ask-green-souq';
  const AskGreenSouqView({super.key});

  @override
  State<AskGreenSouqView> createState() => _AskGreenSouqViewState();
}

class _AskGreenSouqViewState extends State<AskGreenSouqView> {
  final _ctrl = TextEditingController();
  final _scroll = ScrollController();
  final List<_Msg> _msgs = [
    const _Msg(role: 'ai', text: 'أهلاً بك في اسأل السوق الأخضر. اسألني عن الزراعة، التسميد، الري أو أي استفسار عام.'),
  ];
  bool _loading = false;

  @override
  void dispose() {
    _ctrl.dispose();
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final q = _ctrl.text.trim();
    if (q.isEmpty || _loading) return;
    setState(() {
      _msgs.add(_Msg(role: 'user', text: q));
      _loading = true;
      _ctrl.clear();
    });
    _scrollToEnd();
    try {
      if (!SupabaseConfig.isConfigured) {
        throw StateError('خدمة المساعد غير مهيأة حالياً.');
      }
      final answer = await AskGreenSouqDataSource(Supabase.instance.client).ask(q);
      if (!mounted) return;
      setState(() => _msgs.add(_Msg(role: 'ai', text: answer)));
    } catch (_) {
      if (!mounted) return;
      setState(() => _msgs.add(const _Msg(role: 'ai', text: 'تعذر الحصول على رد الآن. حاول مرة أخرى لاحقاً.')));
    } finally {
      if (mounted) setState(() => _loading = false);
      _scrollToEnd();
    }
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(_scroll.position.maxScrollExtent, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const TrText('اسأل السوق الأخضر')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              controller: _scroll,
              padding: EdgeInsets.all(12.r),
              itemCount: _msgs.length + (_loading ? 1 : 0),
              itemBuilder: (context, i) {
                if (i >= _msgs.length) return const Align(alignment: Alignment.centerLeft, child: Padding(padding: EdgeInsets.all(8), child: CircularProgressIndicator()));
                final m = _msgs[i];
                final isUser = m.role == 'user';
                return Align(
                  alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.symmetric(vertical: 4.h),
                    padding: EdgeInsets.all(12.r),
                    constraints: BoxConstraints(maxWidth: 300.w),
                    decoration: BoxDecoration(
                      color: isUser ? theme.colorScheme.primaryContainer : theme.colorScheme.surfaceContainerHighest,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Text(m.text, style: theme.textTheme.bodyMedium),
                  ),
                );
              },
            ),
          ),
          SafeArea(
            top: false,
            child: Padding(
              padding: EdgeInsets.fromLTRB(12.w, 8.h, 12.w, 12.h),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _ctrl,
                      minLines: 1,
                      maxLines: 4,
                      decoration: const InputDecoration(hintText: 'اكتب سؤالك هنا...'),
                      onSubmitted: (_) => _send(),
                    ),
                  ),
                  SizedBox(width: 8.w),
                  IconButton.filled(onPressed: _loading ? null : _send, icon: const Icon(Icons.send)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Msg {
  const _Msg({required this.role, required this.text});
  final String role;
  final String text;
}