import 'package:supabase_flutter/supabase_flutter.dart';

class AskGreenSouqDataSource {
  AskGreenSouqDataSource(this._client);
  final SupabaseClient _client;

  Future<String> ask(String question) async {
    final res = await _client.functions.invoke(
      'ask-green-souq',
      body: {'question': question},
    );
    final data = res.data;
    if (data is Map && data['answer'] is String) {
      return data['answer'] as String;
    }
    if (data is Map && data['reply'] is String) {
      return data['reply'] as String;
    }
    if (data is String && data.trim().isNotEmpty) return data;
    throw StateError('لم يتم استلام رد من المساعد.');
  }
}