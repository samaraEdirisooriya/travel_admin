// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quotation_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuotationModel _$QuotationModelFromJson(Map<String, dynamic> json) =>
    _QuotationModel(
      id: json['id'] as String,
      clientId: json['clientId'] as String,
      eventId: json['eventId'] as String?,
      title: json['title'] as String,
      packageType: json['packageType'] as String,
      numberOfPax: (json['numberOfPax'] as num).toInt(),
      travelStartDate: DateTime.parse(json['travelStartDate'] as String),
      travelEndDate: DateTime.parse(json['travelEndDate'] as String),
      baseExchangeRate: (json['baseExchangeRate'] as num).toDouble(),
      baseCurrency: json['baseCurrency'] as String? ?? 'KRW',
      localCurrency: json['localCurrency'] as String? ?? 'THB',
      totalNetCost: (json['totalNetCost'] as num).toDouble(),
      totalGrossPrice: (json['totalGrossPrice'] as num).toDouble(),
      profitMarginPercentage: (json['profitMarginPercentage'] as num)
          .toDouble(),
      status: json['status'] as String? ?? 'Draft',
      pdfUrl: json['pdfUrl'] as String?,
      remarks: json['remarks'] as String?,
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      updatedAt: json['updatedAt'] == null
          ? null
          : DateTime.parse(json['updatedAt'] as String),
    );

Map<String, dynamic> _$QuotationModelToJson(_QuotationModel instance) =>
    <String, dynamic>{
      'id': instance.id,
      'clientId': instance.clientId,
      'eventId': instance.eventId,
      'title': instance.title,
      'packageType': instance.packageType,
      'numberOfPax': instance.numberOfPax,
      'travelStartDate': instance.travelStartDate.toIso8601String(),
      'travelEndDate': instance.travelEndDate.toIso8601String(),
      'baseExchangeRate': instance.baseExchangeRate,
      'baseCurrency': instance.baseCurrency,
      'localCurrency': instance.localCurrency,
      'totalNetCost': instance.totalNetCost,
      'totalGrossPrice': instance.totalGrossPrice,
      'profitMarginPercentage': instance.profitMarginPercentage,
      'status': instance.status,
      'pdfUrl': instance.pdfUrl,
      'remarks': instance.remarks,
      'createdAt': instance.createdAt?.toIso8601String(),
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
