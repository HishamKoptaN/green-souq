import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../models/suggestion_model.dart';

abstract class SuggestionsRemoteDataSource {
  Future<List<SuggestionModel>> getSuggestions(String userId);
  Future<void> createSuggestion(SuggestionModel suggestion);
}

@LazySingleton(as: SuggestionsRemoteDataSource)
class SuggestionsRemoteDataSourceImpl implements SuggestionsRemoteDataSource {
  final SupabaseClient _client;

  SuggestionsRemoteDataSourceImpl(this._client);

  @override
  Future<List<SuggestionModel>> getSuggestions(String userId) async {
    final rows = await _client
        .from('suggestions')
        .select('id,title,description,user_id,created_at')
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return rows
        .map((row) => SuggestionModel.fromMap(_rowToMap(row), '${row['id']}'))
        .toList();
  }

  @override
  Future<void> createSuggestion(SuggestionModel suggestion) async {
    await _client.from('suggestions').insert({
      'title': suggestion.title,
      'description': suggestion.description,
      'user_id': suggestion.userId,
    });
  }

  Map<String, dynamic> _rowToMap(Map<String, dynamic> row) {
    final createdAt = row['created_at'] as String?;
    return {
      'title': row['title'],
      'description': row['description'],
      'userId': row['user_id'],
      'createdAt': createdAt != null
          ? DateTime.parse(createdAt).millisecondsSinceEpoch
          : null,
    };
  }
}
