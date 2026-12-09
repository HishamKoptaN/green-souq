import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_res_model.freezed.dart';
part 'profile_res_model.g.dart';

@freezed
abstract class ProfileModel with _$ProfileModel {
  const factory ProfileModel({
    required int id,
    String? userType,
    String? avatar,
    String? name,
    String? username,
    String? bio,
    String? address,
    String? latitude,
    String? longitude,
    String? phone,
    @JsonKey(name: 'created_at') @Default('') String createdAt,
    @Default(false) bool verified,
    String? facebook,
    String? whatsapp,
    String? instagram,
    String? tiktok,
  }) = _ProfileModel;

  factory ProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ProfileModelFromJson(json);
}
