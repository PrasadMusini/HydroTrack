import 'package:sipnudge_task/models/hydration_stats.dart';
import 'package:sipnudge_task/data/mock_data.dart';

class MockHydrationDatabase {
  List<HydrationModel> _getAllData() {
    final hydrationDataList = (mockData['hydrationData'] as List<dynamic>)
        .map((item) => HydrationModel.fromJson(item as Map<String, dynamic>))
        .toList();
    return hydrationDataList;
  }

  List<HydrationModel> fetchWeekly() {
    final allData = _getAllData();
    print('weekly: ${allData.toString()}');
    final now = DateTime.now();
    final sevenDaysAgo = now.subtract(const Duration(days: 6));

    final result = allData
        .where(
          (model) =>
              model.date.isAfter(sevenDaysAgo) && model.date.isBefore(now),
        )
        .toList();

    return result;
  }

  List<HydrationModel> fetchMonthly() {
    final allData = _getAllData();
    final now = DateTime.now();
    final thirtyDaysAgo = now.subtract(const Duration(days: 29));

    return allData
        .where(
          (model) =>
              model.date.isAfter(thirtyDaysAgo) && model.date.isBefore(now),
        )
        .toList();
  }

  List<HydrationModel> fetchYearly() {
    final allData = _getAllData();
    final now = DateTime.now();
    final oneYearAgo = now.subtract(const Duration(days: 365));

    return allData
        .where(
          (model) => model.date.isAfter(oneYearAgo) && model.date.isBefore(now),
        )
        .toList();
  }
}
