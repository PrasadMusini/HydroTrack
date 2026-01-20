part of 'analysis_bloc.dart';

abstract class AnalysisEvent extends Equatable {
  const AnalysisEvent();

  @override
  List<Object> get props => [];
}

class LoadWeeklyData extends AnalysisEvent {
  const LoadWeeklyData();
}

class LoadMonthlyData extends AnalysisEvent {
  const LoadMonthlyData();
}

class LoadYearlyData extends AnalysisEvent {
  const LoadYearlyData();
}

class NavigatePrevious extends AnalysisEvent {
  const NavigatePrevious();
}

class NavigateNext extends AnalysisEvent {
  const NavigateNext();
}
