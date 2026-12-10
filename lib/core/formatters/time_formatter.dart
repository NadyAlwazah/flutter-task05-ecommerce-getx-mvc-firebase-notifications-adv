abstract class TimeFormatter {
  static String hms(DateTime time) {
    final period = time.hour >= 12 ? 'PM' : 'AM';

    final hour12 = time.hour % 12 == 0 ? 12 : time.hour % 12;

    final formattedTime = [
      hour12,
      time.minute,
      time.second,
    ].map((part) => part.toString().padLeft(2, '0')).join(':');

    return '$formattedTime $period';
  }

  static String fullDateTime(DateTime dateTime) {
    return '${dateTime.day.toString().padLeft(2, '0')}/'
        '${dateTime.month.toString().padLeft(2, '0')}/'
        '${dateTime.year} • '
        '${hms(dateTime)}';
  }
}
