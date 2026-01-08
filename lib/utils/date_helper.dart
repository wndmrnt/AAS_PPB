import 'package:intl/intl.dart';

class DateHelper {
  static List<String> getLast7Days() {
    final now = DateTime.now();
    final dates = <String>[];
    for (int i = 6; i >= 0; i--) {
      final date = now.subtract(Duration(days: i));
      dates.add(DateFormat('yyyy-MM-dd').format(date));
    }
    return dates;
  }

  static String formatDate(String dateStr) {
    try {
      final date = DateFormat('yyyy-MM-dd').parse(dateStr);
      return DateFormat('EEE, dd MMM', 'id_ID').format(date);
    } catch (e) {
      return dateStr;
    }
  }
}