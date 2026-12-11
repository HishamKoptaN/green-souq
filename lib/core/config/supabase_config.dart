import 'package:green/config/env_config.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// إعدادات Supabase من ملف البيئة الحالي (dev/prod عبر --dart-define ENV).
/// القيم الافتراضية publishable/anon keys العامة لكل بيئة موجودة في
/// DevEnv/ProdEnv؛ يمكن تجاوزها بـ SUPABASE_URL / SUPABASE_ANON_KEY.
abstract final class SupabaseConfig {
  static String get url => EnvConfig.config.supabaseUrl;

  static String get anonKey => EnvConfig.config.supabaseAnonKey;

  /// توفر بيانات الاتصال (تُستخدم كبوابة لتهيئة Supabase في main).
  static bool get hasCredentials => url.isNotEmpty && anonKey.isNotEmpty;

  /// مهيّأ فعلياً وجاهز للاستخدام (آمن في الاختبارات والبيئات غير المهيأة).
  static bool get isConfigured {
    if (!hasCredentials) return false;
    try {
      Supabase.instance;
      return true;
    } catch (_) {
      return false;
    }
  }

  static User? get currentUser {
    if (!isConfigured) return null;
    try {
      return Supabase.instance.client.auth.currentUser;
    } catch (_) {
      return null;
    }
  }

  static String? get currentUserId => currentUser?.id;

  static bool get isGuestUser => currentUser?.isAnonymous ?? false;

  static String? get displayName {
    final metadata = currentUser?.userMetadata;
    final name = metadata?['full_name'] ?? metadata?['name'];
    return name?.toString();
  }

  static String? get avatarUrl {
    final metadata = currentUser?.userMetadata;
    final avatar = metadata?['avatar_url'] ?? metadata?['picture'];
    return avatar?.toString();
  }

  static String? get email => currentUser?.email;

  static String? get phone => currentUser?.phone;
}
