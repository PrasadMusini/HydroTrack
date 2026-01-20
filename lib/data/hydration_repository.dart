import 'package:sipnudge_task/models/hydration_stats.dart';

import 'mock_hydration_db.dart';

enum Intervals { weekly, monthly, yearly }

class HydrationRepository {
  final MockHydrationDatabase db;

  HydrationRepository(this.db);

  List<HydrationModel> getStats(Intervals intervals) {
    print('interval: $intervals');
    switch (intervals) {
      case Intervals.weekly:
        return db.fetchWeekly();
      case Intervals.monthly:
        return db.fetchMonthly();
      case Intervals.yearly:
        return db.fetchYearly();
    }
  }
}
