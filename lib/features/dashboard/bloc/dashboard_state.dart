part of 'dashboard_bloc.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final double totalRevenue;
  final String revenueTrend;
  final int activeQuotations;
  final String activeQuotationsTrend;
  final int activeGuides;
  final String activeGuidesTrend;
  final double profitMargin;
  final String profitMarginTrend;

  const DashboardLoaded({
    required this.totalRevenue,
    required this.revenueTrend,
    required this.activeQuotations,
    required this.activeQuotationsTrend,
    required this.activeGuides,
    required this.activeGuidesTrend,
    required this.profitMargin,
    required this.profitMarginTrend,
  });

  @override
  List<Object> get props => [
    totalRevenue,
    revenueTrend,
    activeQuotations,
    activeQuotationsTrend,
    activeGuides,
    activeGuidesTrend,
    profitMargin,
    profitMarginTrend,
  ];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError({required this.message});

  @override
  List<Object> get props => [message];
}
