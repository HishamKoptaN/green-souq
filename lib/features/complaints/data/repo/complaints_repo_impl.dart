import 'package:injectable/injectable.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import '../../data/models/complaint_model.dart';
import '../../domain/entities/complaint_entity.dart';
import '../../domain/repo/complaints_repo.dart';

abstract class ComplaintsRemoteDataSource {
  Future<List<ComplaintModel>> getComplaints(String userId);
  Future<void> createComplaint(ComplaintModel complaint);
}

@LazySingleton(as: ComplaintsRemoteDataSource)
class ComplaintsRemoteDataSourceImpl implements ComplaintsRemoteDataSource {
  final SupabaseClient _client;

  ComplaintsRemoteDataSourceImpl(this._client);

  @override
  Future<List<ComplaintModel>> getComplaints(String userId) async {
    final rows = await _client
        .from('complaints')
        .select('id,title,description,user_id,created_at')
        .eq('user_id', userId)
        .order('created_at', ascending: false);
    return rows
        .map((row) => ComplaintModel.fromMap(_rowToMap(row), '${row['id']}'))
        .toList();
  }

  @override
  Future<void> createComplaint(ComplaintModel complaint) async {
    await _client.from('complaints').insert({
      'title': complaint.title,
      'description': complaint.description,
      'user_id': complaint.userId,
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

@LazySingleton(as: ComplaintsRepo)
class ComplaintsRepoImpl implements ComplaintsRepo {
  final ComplaintsRemoteDataSource _remoteDataSource;
  final GoTrueClient _auth;

  ComplaintsRepoImpl(this._remoteDataSource, this._auth);

  @override
  Future<List<ComplaintEntity>> getComplaints() async {
    final userId = _auth.currentUser?.id;
    if (userId == null) {
      return const <ComplaintEntity>[];
    }
    final models = await _remoteDataSource.getComplaints(userId);
    return models.map((model) => model.toEntity()).toList();
  }

  @override
  Future<void> createComplaint(ComplaintEntity complaint) async {
    final userId = _auth.currentUser?.id;
    if (userId == null) {
      throw StateError('Cannot create a complaint while signed out');
    }
    final model = ComplaintModel(
      id: complaint.id,
      title: complaint.title,
      description: complaint.description,
      createdAt: complaint.createdAt,
      userId: userId,
    );
    await _remoteDataSource.createComplaint(model);
  }
}
