import 'package:flutter_bloc/flutter_bloc.dart';
import 'quotation_event.dart';
import 'quotation_state.dart';
import '../../../core/network/api_service.dart';

class QuotationBloc extends Bloc<QuotationEvent, QuotationState> {
  QuotationBloc() : super(QuotationInitial()) {
    on<QuotationLoadRequested>(_onLoadRequested);
    on<QuotationAddComponent>(_onAddComponent);
    on<QuotationUpdateMargin>(_onUpdateMargin);
    on<QuotationSaveRequested>(_onSaveRequested);
    on<QuotationCalculateRequested>(_onCalculateRequested);
    on<QuotationGeneratePdfRequested>(_onGeneratePdfRequested);
    on<QuotationGenerateAiSummaryRequested>(_onGenerateAiSummaryRequested);
  }

  void _onLoadRequested(
    QuotationLoadRequested event,
    Emitter<QuotationState> emit,
  ) async {
    emit(QuotationLoading());
    // Simulate API fetch
    await Future.delayed(const Duration(milliseconds: 500));

    emit(
      const QuotationLoaded(
        title: 'Summer Incentive',
        clientName: 'Kim Travel Co.',
        components: [],
        baseExchangeRate: 38.50, // KRW per THB
        totalNetCostkrw: 0,
        totalNetCostthb: 0,
        marginPercentage: 15.0,
        grossTotal: 0,
      ),
    );
  }

  void _onAddComponent(
    QuotationAddComponent event,
    Emitter<QuotationState> emit,
  ) {
    if (state is QuotationLoaded) {
      final currentState = state as QuotationLoaded;

      final newComponent = {
        'description': event.description,
        'netCost': event.netCost,
        'currency': event.currency,
      };

      final updatedComponents = List<Map<String, dynamic>>.from(
        currentState.components,
      )..add(newComponent);

      _recalculateTotals(
        updatedComponents,
        currentState.marginPercentage,
        currentState.baseExchangeRate,
        emit,
        currentState,
      );
    }
  }

  void _onUpdateMargin(
    QuotationUpdateMargin event,
    Emitter<QuotationState> emit,
  ) {
    if (state is QuotationLoaded) {
      final currentState = state as QuotationLoaded;
      _recalculateTotals(
        currentState.components,
        event.marginPercentage,
        currentState.baseExchangeRate,
        emit,
        currentState,
      );
    }
  }

  void _recalculateTotals(
    List<Map<String, dynamic>> components,
    double margin,
    double exchangeRate,
    Emitter<QuotationState> emit,
    QuotationLoaded currentState,
  ) {
    double totalThb = 0;

    for (var comp in components) {
      if (comp['currency'] == 'THB') {
        totalThb += comp['netCost'] as double;
      }
      // Add other currency conversion logic here when needed
    }

    final totalKrw = totalThb * exchangeRate;
    final grossTotalKrw = totalKrw * (1 + (margin / 100));

    emit(
      currentState.copyWith(
        components: components,
        marginPercentage: margin,
        totalNetCostthb: totalThb,
        totalNetCostkrw: totalKrw,
        grossTotal: grossTotalKrw,
      ),
    );
  }

  void _onSaveRequested(
    QuotationSaveRequested event,
    Emitter<QuotationState> emit,
  ) async {
    // Implement save logic here to Supabase
  }

  void _onCalculateRequested(
    QuotationCalculateRequested event,
    Emitter<QuotationState> emit,
  ) async {
    if (state is QuotationLoaded) {
      final currentState = state as QuotationLoaded;
      emit(QuotationLoading());

      try {
        final result = await apiService.calculateQuotation(
          eventType: event.eventType,
          pax: event.pax,
          nights: event.nights,
          packageTier: event.packageTier,
          destinations: event.destinations,
        );

        final newComponents = (result['breakdown'] as List)
            .map(
              (comp) => {
                'description': comp['description'],
                'netCost': comp['netCost'],
                'currency': comp['currency'],
              },
            )
            .toList();

        emit(
          currentState.copyWith(
            components: newComponents,
            marginPercentage:
                result['suggested_margin'] * 100, // backend sends 0.15
            totalNetCostthb: result['net_cost'] * 0.4, // placeholder
            totalNetCostkrw: result['net_cost'].toDouble(),
            grossTotal: result['gross_total'].toDouble(),
          ),
        );
      } catch (e) {
        emit(QuotationError('Calculation Failed: $e'));
      }
    }
  }

  void _onGeneratePdfRequested(
    QuotationGeneratePdfRequested event,
    Emitter<QuotationState> emit,
  ) async {
    try {
      final url = await apiService.generatePdf(event.quotationId);
      // In a real app we would open this URL or download it
      print('Generated PDF URL: $url');
    } catch (e) {
      emit(QuotationError('PDF Generation Failed: $e'));
    }
  }

  void _onGenerateAiSummaryRequested(
    QuotationGenerateAiSummaryRequested event,
    Emitter<QuotationState> emit,
  ) async {
    if (state is QuotationLoaded) {
      final currentState = state as QuotationLoaded;
      // We could optionally emit a loading sub-state here, but for simplicity we await
      try {
        final summary = await apiService.getAiSummary(event.prompt);
        emit(currentState.copyWith(aiSummary: summary));
      } catch (e) {
        emit(QuotationError('AI Generation Failed: $e'));
      }
    }
  }
}
