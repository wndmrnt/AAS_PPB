import 'package:hive/hive.dart';

part 'activity_record.g.dart';

@HiveType(typeId: 1)
class ActivityRecord {
  @HiveField(0)
  final String date; // format: 'yyyy-MM-dd'

  @HiveField(1)
  final int steps;

  @HiveField(2)
  final int minutesActive;

  ActivityRecord({
    required this.date,
    required this.steps,
    required this.minutesActive,
  });
}