import 'package:freezed_annotation/freezed_annotation.dart';

part 'guide_model.freezed.dart';
part 'guide_model.g.dart';

@freezed
abstract class GuideModel with _$GuideModel {
  const factory GuideModel({
    required String id,
    required String name,
    required String email,
    required String phone,
    required List<String> languages,
    required String grade, // e.g., 'A', 'B', 'C'
    double? dailyRate,
    @Default(true) bool isActive,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _GuideModel;

  factory GuideModel.fromJson(Map<String, dynamic> json) =>
      _$GuideModelFromJson(json);
}
