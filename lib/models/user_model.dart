class UserModel {
  final String id;
  final String name;
  final String avatarUrl;
  final int totalRaces;
  final int wins;
  final String bestTime;
  final int coins;
  final int level;

  UserModel({
    required this.id,
    required this.name,
    required this.avatarUrl,
    required this.totalRaces,
    required this.wins,
    required this.bestTime,
    required this.coins,
    required this.level,
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? avatarUrl,
    int? totalRaces,
    int? wins,
    String? bestTime,
    int? coins,
    int? level,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      totalRaces: totalRaces ?? this.totalRaces,
      wins: wins ?? this.wins,
      bestTime: bestTime ?? this.bestTime,
      coins: coins ?? this.coins,
      level: level ?? this.level,
    );
  }
}