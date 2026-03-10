import 'package:freezed_annotation/freezed_annotation.dart';

part 'quotation_model.freezed.dart';
part 'quotation_model.g.dart';

@freezed
abstract class QuotationModel with _$QuotationModel {
  const factory QuotationModel({
    required String id,
    required String clientId,
    String? eventId,
    required String title,
    required String packageType, // Save, Standard, Premium, Incentive, Golf
    required int numberOfPax,
    required DateTime travelStartDate,
    required DateTime travelEndDate,
    required double baseExchangeRate,
    @Default('KRW') String baseCurrency,
    @Default('THB') String localCurrency,
    required double totalNetCost,
    required double totalGrossPrice,
    required double profitMarginPercentage,
    @Default('Draft') String status, // Draft, Review, Approved, Sent, Rejected
    String? pdfUrl, // URL to generated proposal PDF
    String? remarks,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) = _QuotationModel;

  factory QuotationModel.fromJson(Map<String, dynamic> json) =>
      _$QuotationModelFromJson(json);
}
