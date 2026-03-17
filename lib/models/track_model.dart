class TrackModel {
  final String id;
  final String name;
  final String imageUrl;
  final String difficulty;
  final int laps;
  final String location;

  TrackModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.difficulty,
    required this.laps,
    required this.location,
  });
}