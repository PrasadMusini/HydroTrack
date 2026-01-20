part of 'analysis_bloc.dart';

enum AnalysisStatus { initial, loading, success, error }

class AnalysisState extends Equatable {
  final AnalysisStatus status;
  final Intervals interval;
  final DateTime rangeStart;
  final DateTime rangeEnd;
  final List<HydrationModel> stats;
  final String? errorMessage;

  const AnalysisState({
    this.status = AnalysisStatus.initial,
    required this.interval,
    required this.rangeStart,
    required this.rangeEnd,
    required this.stats,
    this.errorMessage,
  });

  @override
  List<Object?> get props => [
    status,
    interval,
    rangeStart,
    rangeEnd,
    stats,
    errorMessage,
  ];

  AnalysisState copyWith({
    AnalysisStatus? status,
    Intervals? interval,
    DateTime? rangeStart,
    DateTime? rangeEnd,
    List<HydrationModel>? stats,
    String? errorMessage,
  }) {
    return AnalysisState(
      status: status ?? this.status,
      interval: interval ?? this.interval,
      rangeStart: rangeStart ?? this.rangeStart,
      rangeEnd: rangeEnd ?? this.rangeEnd,
      stats: stats ?? this.stats,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}
