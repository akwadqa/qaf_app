import 'package:intl/intl.dart';

class Util{
  dynamic addCommonToNumber(dynamic number) => NumberFormat.currency(symbol: '').format(number);
}