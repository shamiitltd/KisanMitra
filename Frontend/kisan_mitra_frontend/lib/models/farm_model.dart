class FarmModel {
  final String id;
  final String name;
  final String subText;
  final String crop;
  final int score;
  final bool isWarning;

  FarmModel({
    required this.id,
    required this.name,
    required this.subText,
    required this.crop,
    required this.score,
    this.isWarning = false,
  });
}
