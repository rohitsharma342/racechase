class CarModel {
  final String id;
  final String name;
  final String imageUrl;
  final int speed;
  final int acceleration;
  final int handling;
  final bool isUnlocked;

  CarModel({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.speed,
    required this.acceleration,
    required this.handling,
    this.isUnlocked = false,
  });
}