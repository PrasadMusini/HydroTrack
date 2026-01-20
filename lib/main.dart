import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sipnudge_task/bloc/analysis_bloc.dart';
import 'package:sipnudge_task/data/hydration_repository.dart';
import 'package:sipnudge_task/data/mock_hydration_db.dart';
import 'package:sipnudge_task/navigation/router.dart';
import 'package:sipnudge_task/navigation/router_config.dart';

void main() {
  final goRouterConfig = GoRouterConfig(Routes.screenHome.path);
  runApp(MyApp(goRouterConfig));
}

class MyApp extends StatelessWidget {
  final GoRouterConfig goRouterConfig;
  const MyApp(this.goRouterConfig, {super.key});

  @override
  Widget build(BuildContext context) {
    return MultiRepositoryProvider(
      providers: [
        RepositoryProvider(
          create: (_) => HydrationRepository(MockHydrationDatabase()),
        ),
      ],
      child: MultiBlocProvider(
        providers: [
          BlocProvider(
            create: (context) =>
                AnalysisBloc(context.read<HydrationRepository>()),
          ),
        ],
        child: MaterialApp.router(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(fontFamily: 'Urbanist'),
          routerDelegate: goRouterConfig.router.routerDelegate,
          routeInformationParser: goRouterConfig.router.routeInformationParser,
          routeInformationProvider:
              goRouterConfig.router.routeInformationProvider,
        ),
      ),
    );
  }
}
