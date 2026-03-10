// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cost_component_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CostComponentModel _$CostComponentModelFromJson(Map<String, dynamic> json) =>
    _CostComponentModel(
      id: json['id'] as String,
      quotationId: json['quotationId'] as String,
      category: json['category'] as String,
      description: json['description'] as String,
      netCost: (json['netCost'] as num).toDouble(),
      currency: json['currency'] as String,
      quantity: (json['quantity'] as num?)?.toInt() ?? 1,
      days: (json['days'] as num).toInt(),
      marginPercentage: (json['marginPercentage'] as num?)?.toDouble(),
      totalGross: (json['totalGross'] as num).toDouble(),
      remark: json['remark'] as String?,
    );

Map<String, dynamic> _$CostComponentModelToJson(_CostComponentModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'quotationId': instance.quotationId,
      'category': instance.category,
      'description': instance.description,
      'netCost': instance.netCost,
      'currency': instance.currency,
      'quantity': instance.quantity,
      'days': instance.days,
      'marginPercentage': instance.marginPercentage,
      'totalGross': instance.totalGross,
      'remark': instance.remark,
    };
