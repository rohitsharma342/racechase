class RaceModel {
  final String id;
  final String trackName;
  final String carName;
  final String time;
  final int position;
  final DateTime date;
  final bool isWin;

  RaceModel({
    required this.id,
    required this.trackName,
    required this.carName,
    required this.time,
    required this.position,
    required this.date,
    required this.isWin,
  });
}