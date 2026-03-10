import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'dashboard_event.dart';
part 'dashboard_state.dart';

class DashboardBloc extends Bloc<DashboardEvent, DashboardState> {
  DashboardBloc() : super(DashboardInitial()) {
    on<DashboardLoadRequested>((event, emit) async {
      emit(DashboardLoading());
      try {
        // TODO: Replace with actual Supabase queries
        // Example mock data delay
        await Future.delayed(const Duration(seconds: 1));

        emit(
          const DashboardLoaded(
            totalRevenue: 248730.0,
            revenueTrend: "+12.3%",
            activeQuotations: 1246,
            activeQuotationsTrend: "+87",
            activeGuides: 47,
            activeGuidesTrend: "+3",
            profitMargin: 18.4,
            profitMarginTrend: "+2.1%",
          ),
        );
      } catch (e) {
        emit(DashboardError(message: e.toString()));
      }
    });
  }
}
