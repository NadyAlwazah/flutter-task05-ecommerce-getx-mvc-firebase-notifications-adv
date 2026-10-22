extension PriceFormatter on double {
  String get wholePart => toStringAsFixed(2).split('.').first;

  String get decimalPart => toStringAsFixed(2).split('.').last;
}
