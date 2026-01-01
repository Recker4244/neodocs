class RangeModel {
  final double min;
  final double max;
  final String meaning;
  final String color;

  RangeModel({
    required this.min,
    required this.max,
    required this.meaning,
    required this.color,
  });

  factory RangeModel.fromJson(Map<String, dynamic> json) {
    final rangeParts = (json['range'] as String).split('-');

    return RangeModel(
      min: double.parse(rangeParts[0]),
      max: double.parse(rangeParts[1]),
      meaning: json['meaning'],
      color: json['color'],
    );
  }
}
