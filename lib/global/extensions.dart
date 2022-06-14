extension DateFormat on DateTime{
  String get formattedDate => toString().split(' ').first;
}

extension StringExtension on String{
  int get versionToInt => int.parse(split('.').join());
}