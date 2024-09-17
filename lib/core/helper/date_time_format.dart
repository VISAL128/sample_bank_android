import 'package:intl/intl.dart';

String dateTimeFormat() {
  DateTime dateTime = DateTime.now();
  String formatedDateTime = DateFormat('yyyy-MM-dd HH:mm:ss').format(dateTime);
  return formatedDateTime;
}
