import 'package:equatable/equatable.dart';

abstract class QuotationEvent extends Equatable {
  const QuotationEvent();

  @override
  List<Object?> get props => [];
}

class QuotationLoadRequested extends QuotationEvent {
  final String id;
  const QuotationLoadRequested(this.id);

  @override
  List<Object?> get props => [id];
}

class QuotationAddComponent extends QuotationEvent {
  final String description;
  final double netCost;
  final String currency;

  const QuotationAddComponent({
    required this.description,
    required this.netCost,
    required this.currency,
  });

  @override
  List<Object?> get props => [description, netCost, currency];
}

class QuotationUpdateMargin extends QuotationEvent {
  final double marginPercentage;
  const QuotationUpdateMargin(this.marginPercentage);

  @override
  List<Object?> get props => [marginPercentage];
}

class QuotationSaveRequested extends QuotationEvent {}

class QuotationCalculateRequested extends QuotationEvent {
  final String eventType;
  final int pax;
  final int nights;
  final String packageTier;
  final List<String> destinations;

  const QuotationCalculateRequested({
    required this.eventType,
    required this.pax,
    required this.nights,
    required this.packageTier,
    required this.destinations,
  });

  @override
  List<Object?> get props => [
    eventType,
    pax,
    nights,
    packageTier,
    destinations,
  ];
}

class QuotationGeneratePdfRequested extends QuotationEvent {
  final String quotationId;
  const QuotationGeneratePdfRequested(this.quotationId);

  @override
  List<Object?> get props => [quotationId];
}

class QuotationGenerateAiSummaryRequested extends QuotationEvent {
  final String prompt;
  const QuotationGenerateAiSummaryRequested(this.prompt);

  @override
  List<Object?> get props => [prompt];
}
