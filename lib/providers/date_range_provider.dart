
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DateRange {
  final DateTime start;
  final DateTime end;
  final String label;

  DateRange(this.start, this.end, this.label);
}

class DateRangeNotifier extends Notifier<DateRange> {
  @override
  DateRange build() {
    return _thisMonth();
  }

  static DateRange _thisMonth() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month, 1);
    final end = DateTime(now.year, now.month + 1, 0);
    return DateRange(start, end, 'This Month');
  }

  void setRange(DateTime start, DateTime end, String label) {
    state = DateRange(start, end, label);
  }
  
  void setThisMonth() => state = _thisMonth();
  
  void setLastMonth() {
    final now = DateTime.now();
    final start = DateTime(now.year, now.month - 1, 1);
    final end = DateTime(now.year, now.month, 0);
    state = DateRange(start, end, 'Last Month');
  }
}

final dateRangeProvider = NotifierProvider<DateRangeNotifier, DateRange>(() {
  return DateRangeNotifier();
});
