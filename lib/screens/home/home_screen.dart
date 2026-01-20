import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sipnudge_task/bloc/analysis_bloc.dart';
import 'package:sipnudge_task/data/hydration_repository.dart';
import 'package:sipnudge_task/data/mock_hydration_db.dart';
import 'package:sipnudge_task/screens/home/screens/drinkcompletion_card.dart';
import 'package:sipnudge_task/screens/home/screens/hydrationsource_card.dart';
import 'package:sipnudge_task/screens/home/screens/period_selector.dart';
import 'package:sipnudge_task/utils/color.dart';
import 'package:skeletonizer/skeletonizer.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => AnalysisBloc(HydrationRepository(MockHydrationDatabase())),
      child: const HomeView(),
    );
  }
}

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  @override
  void initState() {
    super.initState();
    context.read<AnalysisBloc>().add(const LoadWeeklyData());
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AnalysisBloc, AnalysisState>(
      buildWhen: (p, c) =>
          p.status != c.status ||
          p.interval != c.interval ||
          p.stats != c.stats,
      builder: (context, state) {
        return Scaffold(
          // appBar: AppBar(),
          body: Center(
            child: Container(
              width: double.infinity,
              height: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    CustomColor.gradientColorOne,
                    CustomColor.gradientColorTwo,
                  ],
                  stops: [0.0, 0.98],
                ),
              ),
              child: BlocBuilder<AnalysisBloc, AnalysisState>(
                builder: (context, state) {
                  if (state.status == AnalysisStatus.loading) {
                    return Skeletonizer(
                      enabled: true,
                      child: body(state, context),
                    );
                  } else if (state.status == AnalysisStatus.error) {
                    return Center(
                      child: Text(
                        state.errorMessage ?? 'An error occurred',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    );
                  } else {
                    return body(state, context);
                  }
                },
              ),
            ),
          ),
        );
      },
    );
  }

  SingleChildScrollView body(AnalysisState state, BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 40),
          PeriodSelector(
            selected: state.interval,
            rangeStart: state.rangeStart,
            rangeEnd: state.rangeEnd,
            onChanged: (interval) {
              if (interval == Intervals.weekly) {
                context.read<AnalysisBloc>().add(const LoadWeeklyData());
              } else if (interval == Intervals.monthly) {
                context.read<AnalysisBloc>().add(const LoadMonthlyData());
              } else if (interval == Intervals.yearly) {
                context.read<AnalysisBloc>().add(const LoadYearlyData());
              }
            },
          ),
          const SizedBox(height: 20),
          DrinkCompletionCard(stats: state.stats),
          const SizedBox(height: 20),
          HydrationSourceCard(stats: state.stats),
        ],
      ),
    );
  }
}
