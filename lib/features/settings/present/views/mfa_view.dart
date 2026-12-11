import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:green/core/theme/extensions/theme_ext.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../widgets/mfa_enroll_form.dart';

/// إعداد التحقق بخطوتين عبر تطبيق المصادقة (Supabase Auth TOTP).
class MfaView extends StatefulWidget {
  const MfaView({super.key});
  static const String routeName = 'mfa';
  @override
  State<MfaView> createState() => _MfaViewState();
}

class _MfaViewState extends State<MfaView> {
  final _otpController = TextEditingController();
  String? _secretKey;
  String? _pendingFactorId;
  List<Factor> _factors = [];
  bool _loading = true;
  bool _busy = false;
  String? _error;

  GoTrueClient get _auth => Supabase.instance.client.auth;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _otpController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    try {
      if (_auth.currentUser == null) {
        _error = 'سجّل الدخول أولاً لتفعيل التحقق بخطوتين';
      } else {
        final response = await _auth.mfa.listFactors();
        _factors = response.all;
        if (_factors.isEmpty) {
          final enrolled = await _auth.mfa.enroll(
            factorType: FactorType.totp,
            friendlyName: 'تطبيق المصادقة',
          );
          _pendingFactorId = enrolled.id;
          _secretKey = enrolled.totp?.secret;
        } else {
          _secretKey = null;
          _pendingFactorId = null;
        }
      }
    } catch (e) {
      _error = e.toString();
    }
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  Future<void> _enroll() async {
    final factorId = _pendingFactorId;
    if (factorId == null || _otpController.text.trim().length < 6) {
      setState(() => _error = 'أدخل الرمز المكوّن من ٦ أرقام');
      return;
    }
    setState(() => _busy = true);
    try {
      await _auth.mfa.challengeAndVerify(
        factorId: factorId,
        code: _otpController.text.trim(),
      );
      await _load();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _unenroll(String factorId) async {
    setState(() => _busy = true);
    try {
      await _auth.mfa.unenroll(factorId);
      await _load();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('التحقق بخطوتين')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: .all(16.r),
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  if (_error != null)
                    Text(
                      _error!,
                      style: TextStyle(color: context.colorScheme.error),
                    ),
                  if (_factors.isEmpty && _secretKey != null)
                    MfaEnrollForm(
                      secretKey: _secretKey!,
                      controller: _otpController,
                      busy: _busy,
                      onEnroll: _enroll,
                      onCopy: () {
                        Clipboard.setData(
                          ClipboardData(text: _secretKey!),
                        );
                      },
                    )
                  else
                    ..._factors.map(
                      (factor) => ListTile(
                        leading: const Icon(Icons.verified_user),
                        title: Text(factor.friendlyName ?? 'تطبيق المصادقة'),
                        subtitle: Text(factor.id),
                        trailing: IconButton(
                          onPressed: _busy
                              ? null
                              : () => _unenroll(factor.id),
                          icon: Icon(
                            Icons.delete_outline,
                            color: context.colorScheme.error,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
