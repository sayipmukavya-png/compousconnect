import 'package:intl/intl.dart';

class Formatters {
  static String shortDate(DateTime date) {
    return DateFormat('MMM d').format(date);
  }

  static String time12Hour(DateTime dateTime) {
    return DateFormat('h:mm a').format(dateTime);
  }

  static String capitalize(String text) {
    if (text.isEmpty) return text;
    return text[0].toUpperCase() + text.substring(1);
  }

  static String truncate(String text, {int limit = 80}) {
    if (text.length <= limit) return text;
    return '${text.substring(0, limit)}...';
  }
}
