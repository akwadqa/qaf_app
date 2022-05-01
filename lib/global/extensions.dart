extension DateFormat on DateTime{
  String get formattedDate => toString().split(' ').first;
}