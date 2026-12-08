abstract class TimeFormatter {
  static String hms(DateTime time) => [
    time.hour,
    time.minute,
    time.second,
  ].map((part) => part.toString().padLeft(2, '0')).join(':');
}
