import 'package:equatable/equatable.dart';

abstract class QuotationState extends Equatable {
  const QuotationState();

  @override
  List<Object?> get props => [];
}

class QuotationInitial extends QuotationState {}

class QuotationLoading extends QuotationState {}

class QuotationLoaded extends QuotationState {
  final String title;
  final String clientName;
  final List<Map<String, dynamic>> components;
  final double baseExchangeRate;
  final double totalNetCostkrw;
  final double totalNetCostthb;
  final double marginPercentage;
  final double grossTotal;
  final String? aiSummary;

  const QuotationLoaded({
    required this.title,
    required this.clientName,
    required this.components,
    required this.baseExchangeRate,
    required this.totalNetCostkrw,
    required this.totalNetCostthb,
    required this.marginPercentage,
    required this.grossTotal,
    this.aiSummary,
  });

  QuotationLoaded copyWith({
    String? title,
    String? clientName,
    List<Map<String, dynamic>>? components,
    double? baseExchangeRate,
    double? totalNetCostkrw,
    double? totalNetCostthb,
    double? marginPercentage,
    double? grossTotal,
    String? aiSummary,
  }) {
    return QuotationLoaded(
      title: title ?? this.title,
      clientName: clientName ?? this.clientName,
      components: components ?? this.components,
      baseExchangeRate: baseExchangeRate ?? this.baseExchangeRate,
      totalNetCostkrw: totalNetCostkrw ?? this.totalNetCostkrw,
      totalNetCostthb: totalNetCostthb ?? this.totalNetCostthb,
      marginPercentage: marginPercentage ?? this.marginPercentage,
      grossTotal: grossTotal ?? this.grossTotal,
      aiSummary: aiSummary ?? this.aiSummary,
    );
  }

  @override
  List<Object?> get props => [
    title,
    clientName,
    components,
    baseExchangeRate,
    totalNetCostkrw,
    totalNetCostthb,
    marginPercentage,
    grossTotal,
    aiSummary,
  ];
}

class QuotationError extends QuotationState {
  final String message;
  const QuotationError(this.message);

  @override
  List<Object?> get props => [message];
}
