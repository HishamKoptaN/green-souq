import 'package:supabase_flutter/supabase_flutter.dart';

/// إعدادات Supabase تُمرَّر عبر --dart-define (لا مفاتيح داخل المستودع).
abstract final class SupabaseConfig {
  static const String url = String.fromEnvironment('SUPABASE_URL');
  static const String anonKey = String.fromEnvironment('SUPABASE_ANON_KEY');

  static bool get isConfigured => url.isNotEmpty && anonKey.isNotEmpty;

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
