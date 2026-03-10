import 'package:freezed_annotation/freezed_annotation.dart';

part 'cost_component_model.freezed.dart';
part 'cost_component_model.g.dart';

@freezed
abstract class CostComponentModel with _$CostComponentModel {
  const factory CostComponentModel({
    required String id,
    required String quotationId,
    required String category, // Hotel, Meal, Vehicle, Guide, Attraction, Other
    required String description,
    required double netCost,
    required String currency,
    @Default(1) int quantity,
    required int days, // For daily rates
    double? marginPercentage,
    required double totalGross, // Calculated field ideally
    String? remark,
  }) = _CostComponentModel;

  factory CostComponentModel.fromJson(Map<String, dynamic> json) =>
      _$CostComponentModelFromJson(json);
}
