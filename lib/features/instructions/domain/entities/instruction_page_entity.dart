import 'package:freezed_annotation/freezed_annotation.dart';

part 'instruction_page_entity.freezed.dart';

@freezed
abstract class InstructionPageEntity with _$InstructionPageEntity {
  const factory InstructionPageEntity({
    required String imagePath,
    required String title,
    String? englishImagePath,
    String? description,
  }) = _InstructionPageEntity;

  const InstructionPageEntity._();

  String imagePathFor(String languageCode) {
    if (languageCode == 'ar' || englishImagePath == null) {
      return imagePath;
    }
    return englishImagePath!;
  }
}
