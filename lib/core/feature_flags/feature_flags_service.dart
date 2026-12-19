import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../config/supabase_config.dart';

/// مفاتيح أقسام التطبيق القابلة للتحكم من لوحة التحكم.
abstract final class FeatureKeys {
  static const String products = 'products';
  static const String jobs = 'jobs';
  static const String auctions = 'auctions';
  static const String askGreenSouq = 'ask_green_souq';
  static const String greenInfo = 'green_info';
}

/// حالة تفعيل/إيقاف أقسام التطبيق من جدول `feature_flags` في Supabase.
///
/// القيمة الافتراضية عند غياب الصف أو فشل الجلب هي التفعيل (fail-open)،
/// ولا يُخفى القسم إلا عند وجود صف صريح بقيمة `enabled = false`.
class FeatureFlagsService {
  FeatureFlagsService._();

  static final FeatureFlagsService instance = FeatureFlagsService._();

  final ValueNotifier<Map<String, bool>> flagsNotifier =
      ValueNotifier<Map<String, bool>>(<String, bool>{});

  bool isEnabled(String key) => flagsNotifier.value[key] != false;

  Future<void> refresh() async {
    if (!SupabaseConfig.isConfigured) return;
    try {
      final rows = await Supabase.instance.client
          .from('feature_flags')
          .select('key,enabled');
      final flags = <String, bool>{
        for (final row in rows)
          if (row['key'] is String)
            row['key'] as String: row['enabled'] == true,
      };
      flagsNotifier.value = flags;
    } catch (_) {
      // إبقاء القيم الحالية/الافتراضية عند أي فشل في الجلب.
    }
  }
}
