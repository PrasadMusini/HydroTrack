import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sipnudge_task/data/hydration_repository.dart';
import 'package:sipnudge_task/models/hydration_stats.dart';

part 'analysis_event.dart';
part 'analysis_state.dart';

class AnalysisBloc extends Bloc<AnalysisEvent, AnalysisState> {
  final HydrationRepository repository;

  AnalysisBloc(this.repository)
    : super(
        AnalysisState(
          status: AnalysisStatus.initial,
          interval: Intervals.weekly,
          rangeStart: DateTime.now().subtract(const Duration(days: 6)),
          rangeEnd: DateTime.now(),
          stats: [],
        ),
      ) {
    on<LoadWeeklyData>(_onLoadWeeklyData);
    on<LoadMonthlyData>(_onLoadMonthlyData);
    on<LoadYearlyData>(_onLoadYearlyData);
    on<NavigatePrevious>(_onNavigatePrevious);
    on<NavigateNext>(_onNavigateNext);
  }

  Future<void> _onLoadWeeklyData(
    LoadWeeklyData event,
    Emitter<AnalysisState> emit,
  ) async {
    emit(state.copyWith(status: AnalysisStatus.loading));
    try {
      await Future.delayed(const Duration(seconds: 1));
      final now = DateTime.now();
      final stats = repository.getStats(Intervals.weekly);
      emit(
        state.copyWith(
          status: AnalysisStatus.success,
          interval: Intervals.weekly,
          rangeStart: now.subtract(const Duration(days: 7)),
          rangeEnd: now,
          stats: stats,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AnalysisStatus.error,
          errorMessage: 'Failed to load weekly data: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> _onLoadMonthlyData(
    LoadMonthlyData event,
    Emitter<AnalysisState> emit,
  ) async {
    emit(state.copyWith(status: AnalysisStatus.loading));
    try {
      await Future.delayed(const Duration(seconds: 1));
      final now = DateTime.now();
      final stats = repository.getStats(Intervals.monthly);
      emit(
        state.copyWith(
          status: AnalysisStatus.success,
          interval: Intervals.monthly,
          rangeStart: now.subtract(const Duration(days: 30)),
          rangeEnd: now,
          stats: stats,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AnalysisStatus.error,
          errorMessage: 'Failed to load monthly data: ${e.toString()}',
        ),
      );
    }
  }

  Future<void> _onLoadYearlyData(
    LoadYearlyData event,
    Emitter<AnalysisState> emit,
  ) async {
    emit(state.copyWith(status: AnalysisStatus.loading));
    try {
      await Future.delayed(const Duration(seconds: 1));
      final now = DateTime.now();
      final stats = repository.getStats(Intervals.yearly);
      emit(
        state.copyWith(
          status: AnalysisStatus.success,
          interval: Intervals.yearly,
          rangeStart: now.subtract(const Duration(days: 365)),
          rangeEnd: now,
          stats: stats,
        ),
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AnalysisStatus.error,
          errorMessage: 'Failed to load yearly data: ${e.toString()}',
        ),
      );
    }
  }

  void _onNavigatePrevious(
    NavigatePrevious event,
    Emitter<AnalysisState> emit,
  ) {
    _shiftRange(emit, backward: true);
  }

  void _onNavigateNext(NavigateNext event, Emitter<AnalysisState> emit) {
    _shiftRange(emit, backward: false);
  }

  void _shiftRange(Emitter<AnalysisState> emit, {required bool backward}) {
    final delta = state.interval == Intervals.weekly
        ? const Duration(days: 7)
        : state.interval == Intervals.monthly
        ? const Duration(days: 30)
        : const Duration(days: 365);

    emit(
      state.copyWith(
        rangeStart: backward
            ? state.rangeStart.subtract(delta)
            : state.rangeStart.add(delta),
        rangeEnd: backward
            ? state.rangeEnd.subtract(delta)
            : state.rangeEnd.add(delta),
      ),
    );
  }
}
