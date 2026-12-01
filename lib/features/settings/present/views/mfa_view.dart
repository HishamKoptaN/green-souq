import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import '../widgets/mfa_enroll_form.dart';
import '../../../../core/theme/extensions/theme_ext.dart';

/// إعداد التحقق بخطوتين عبر تطبيق المصادقة (TOTP).
class MfaView extends StatefulWidget {
  const MfaView({super.key});
  static const String routeName = 'mfa';
  @override
  State<MfaView> createState() => _MfaViewState();
}

class _MfaViewState extends State<MfaView> {
  final _otpController = TextEditingController();
  TotpSecret? _secret;
  List<MultiFactorInfo> _factors = [];
  bool _loading = true;
  bool _busy = false;
  String? _error;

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
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        _error = 'سجّل الدخول أولاً لتفعيل التحقق بخطوتين';
      } else {
        _factors = await user.multiFactor.getEnrolledFactors();
        _secret = _factors.isEmpty
            ? await TotpMultiFactorGenerator.generateSecret(
                await user.multiFactor.getSession(),
              )
            : null;
      }
    } catch (e) {
      _error = e.toString();
    }
    if (mounted) {
      setState(() => _loading = false);
    }
  }

  Future<void> _enroll() async {
    final secret = _secret;
    if (secret == null || _otpController.text.trim().length < 6) {
      setState(() => _error = 'أدخل الرمز المكوّن من ٦ أرقام');
      return;
    }
    setState(() => _busy = true);
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        return;
      }
      final assertion =
          await TotpMultiFactorGenerator.getAssertionForEnrollment(
            secret,
            _otpController.text.trim(),
          );
      await user.multiFactor.enroll(assertion, displayName: 'تطبيق المصادقة');
      await _load();
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) {
        setState(() => _busy = false);
      }
    }
  }

  Future<void> _unenroll(String uid) async {
    setState(() => _busy = true);
    try {
      final user = FirebaseAuth.instance.currentUser;
      await user?.multiFactor.unenroll(factorUid: uid);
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
                  if (_factors.isEmpty && _secret != null)
                    MfaEnrollForm(
                      secret: _secret!,
                      controller: _otpController,
                      busy: _busy,
                      onEnroll: _enroll,
                      onCopy: () {
                        Clipboard.setData(
                          ClipboardData(text: _secret!.secretKey),
                        );
                      },
                    )
                  else
                    ..._factors.map(
                      (factor) => ListTile(
                        leading: const Icon(Icons.verified_user),
                        title: Text(factor.displayName ?? 'تطبيق المصادقة'),
                        subtitle: Text(factor.uid),
                        trailing: IconButton(
                          onPressed: _busy
                              ? null
                              : () => _unenroll(factor.uid),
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
