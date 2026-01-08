import 'package:flutter/foundation.dart';
import 'package:intl/intl.dart';
import 'package:langkah_sehat/data/datasources/local/activity_local_datasource.dart';
import 'package:langkah_sehat/data/models/activity_record.dart';
import 'package:langkah_sehat/utils/date_helper.dart';

class ActivityProvider with ChangeNotifier {
  final ActivityLocalDatasource _datasource = ActivityLocalDatasource();
  static const int _defaultTarget = 5000;
  int _dailyTarget = _defaultTarget;
  int _todaySteps = 0;
  int _todayMinutes = 0;

  int get dailyTarget => _dailyTarget;
  int get todaySteps => _todaySteps;
  int get todayMinutes => _todayMinutes;
  double get progress => _dailyTarget > 0 ? (_todaySteps / _dailyTarget).clamp(0.0, 1.0) : 0.0;

  void loadTodayData() {
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final record = _datasource.getRecordByDate(today);
    if (record != null) {
      _todaySteps = record.steps;
      _todayMinutes = record.minutesActive;
    } else {
      _todaySteps = 0;
      _todayMinutes = 0;
    }
    notifyListeners();
  }

  Future<void> saveTodayActivity(int steps, int minutes) async {
    if (steps < 0 || minutes < 0) {
      throw Exception('Langkah dan menit harus ≥ 0');
    }
    final today = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final record = ActivityRecord(
      date: today,
      steps: steps,
      minutesActive: minutes,
    );
    await _datasource.saveRecord(record);
    loadTodayData(); // auto-refresh
  }

  List<ActivityRecord> getLast7DaysData() {
    final dates = DateHelper.getLast7Days();
    return _datasource.getRecordsForWeek(dates);
  }

  void updateTarget(int newTarget) {
    if (newTarget > 0) {
      _dailyTarget = newTarget;
      notifyListeners();
    }
  }
}