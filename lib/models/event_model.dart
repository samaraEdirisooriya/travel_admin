import 'package:freezed_annotation/freezed_annotation.dart';

part 'event_model.freezed.dart';
part 'event_model.g.dart';

@freezed
abstract class EventModel with _$EventModel {
  const factory EventModel({
    required String id,
    required String clientId,
    String? assignedGuideId,
    required String title,
    required String destination,
    required DateTime startDate,
    required DateTime endDate,
    required int numberOfPax,
    @Default('Pending')
    String status, // Pending, Approved, Ongoing, Completed, Cancelled
    String? quotationId,
    String? notes,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _EventModel;

  factory EventModel.fromJson(Map<String, dynamic> json) =>
      _$EventModelFromJson(json);
}
