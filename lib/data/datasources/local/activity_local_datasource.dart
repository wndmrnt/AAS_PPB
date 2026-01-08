import 'package:hive/hive.dart';
import 'package:langkah_sehat/data/models/activity_record.dart';

class ActivityLocalDatasource {
  final Box<ActivityRecord> _box = Hive.box<ActivityRecord>('activity_records');

  Future<void> saveRecord(ActivityRecord record) async {
    await _box.put(record.date, record);
  }

  ActivityRecord? getRecordByDate(String date) {
    return _box.get(date);
  }

  List<ActivityRecord> getRecordsForWeek(List<String> dates) {
    final records = <ActivityRecord>[];
    for (final date in dates) {
      final record = _box.get(date);
      if (record != null) {
        records.add(record);
      }
    }
    return records;
  }
}