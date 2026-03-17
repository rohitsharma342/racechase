import '../models/car_model.dart';
import '../models/track_model.dart';
import '../models/user_model.dart';
import '../models/race_model.dart';
import '../models/notification_model.dart';

class StaticData {
  static List<CarModel> cars = [
    CarModel(
      id: '1',
      name: 'Thunder Bolt',
      imageUrl: 'https://images.unsplash.com/photo-1544636331-e26879cd4d9b?w=400',
      speed: 95,
      acceleration: 88,
      handling: 82,
      isUnlocked: true,
    ),
    CarModel(
      id: '2',
      name: 'Night Rider',
      imageUrl: 'https://images.unsplash.com/photo-1503376780353-7e6692767b70?w=400',
      speed: 90,
      acceleration: 92,
      handling: 85,
      isUnlocked: true,
    ),
    CarModel(
      id: '3',
      name: 'Speed Demon',
      imageUrl: 'https://images.unsplash.com/photo-1525609004556-c46c7d6cf023?w=400',
      speed: 98,
      acceleration: 85,
      handling: 78,
      isUnlocked: true,
    ),
    CarModel(
      id: '4',
      name: 'Shadow Runner',
      imageUrl: 'https://images.unsplash.com/photo-1542362567-b07e54358753?w=400',
      speed: 88,
      acceleration: 90,
      handling: 92,
      isUnlocked: false,
    ),
    CarModel(
      id: '5',
      name: 'Inferno',
      imageUrl: 'https://images.unsplash.com/photo-1558618666-fcd25c85cd64?w=400',
      speed: 100,
      acceleration: 95,
      handling: 88,
      isUnlocked: false,
    ),
    CarModel(
      id: '6',
      name: 'Vortex',
      imageUrl: 'https://images.unsplash.com/photo-1494976388531-d1058494cdd8?w=400',
      speed: 92,
      acceleration: 94,
      handling: 90,
      isUnlocked: false,
    ),
  ];

  static List<TrackModel> tracks = [
    TrackModel(
      id: '1',
      name: 'Desert Storm',
      imageUrl: 'https://images.unsplash.com/photo-1547234935-80c7145ec969?w=400',
      difficulty: 'Easy',
      laps: 3,
      location: 'Arizona, USA',
    ),
    TrackModel(
      id: '2',
      name: 'Mountain Pass',
      imageUrl: 'https://images.unsplash.com/photo-1519681393784-d120267933ba?w=400',
      difficulty: 'Medium',
      laps: 4,
      location: 'Swiss Alps',
    ),
    TrackModel(
      id: '3',
      name: 'Night City',
      imageUrl: 'https://images.unsplash.com/photo-1514565131-fce0801e5785?w=400',
      difficulty: 'Hard',
      laps: 5,
      location: 'Tokyo, Japan',
    ),
    TrackModel(
      id: '4',
      name: 'Coastal Highway',
      imageUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400',
      difficulty: 'Easy',
      laps: 3,
      location: 'California, USA',
    ),
    TrackModel(
      id: '5',
      name: 'Thunder Valley',
      imageUrl: 'https://images.unsplash.com/photo-1506905925346-21bda4d32df4?w=400',
      difficulty: 'Hard',
      laps: 6,
      location: 'Norway',
    ),
  ];

  static UserModel currentUser = UserModel(
    id: '1',
    name: 'Speed Racer',
    avatarUrl: 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=200',
    totalRaces: 48,
    wins: 32,
    bestTime: '1:23.456',
    coins: 12500,
    level: 15,
  );

  static List<RaceModel> raceHistory = [
    RaceModel(
      id: '1',
      trackName: 'Desert Storm',
      carName: 'Thunder Bolt',
      time: '2:15.342',
      position: 1,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      isWin: true,
    ),
    RaceModel(
      id: '2',
      trackName: 'Night City',
      carName: 'Night Rider',
      time: '3:45.123',
      position: 3,
      date: DateTime.now().subtract(const Duration(days: 1)),
      isWin: false,
    ),
    RaceModel(
      id: '3',
      trackName: 'Mountain Pass',
      carName: 'Speed Demon',
      time: '2:58.789',
      position: 2,
      date: DateTime.now().subtract(const Duration(days: 2)),
      isWin: false,
    ),
    RaceModel(
      id: '4',
      trackName: 'Coastal Highway',
      carName: 'Thunder Bolt',
      time: '1:55.432',
      position: 1,
      date: DateTime.now().subtract(const Duration(days: 3)),
      isWin: true,
    ),
  ];

  static List<Map<String, dynamic>> leaderboard = [
    {'rank': 1, 'name': 'ProRacer99', 'score': 15420, 'avatar': 'https://images.unsplash.com/photo-1535713875002-d1d0cf377fde?w=100'},
    {'rank': 2, 'name': 'SpeedKing', 'score': 14850, 'avatar': 'https://images.unsplash.com/photo-1599566150163-29194dcabd36?w=100'},
    {'rank': 3, 'name': 'NightRider', 'score': 14200, 'avatar': 'https://images.unsplash.com/photo-1527980965255-d3b416303d12?w=100'},
    {'rank': 4, 'name': 'Speed Racer', 'score': 12500, 'avatar': 'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=100'},
    {'rank': 5, 'name': 'TurboMax', 'score': 11800, 'avatar': 'https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=100'},
    {'rank': 6, 'name': 'DriftMaster', 'score': 11200, 'avatar': 'https://images.unsplash.com/photo-1500648767791-00dcc994a43e?w=100'},
    {'rank': 7, 'name': 'RacingLegend', 'score': 10900, 'avatar': 'https://images.unsplash.com/photo-1438761681033-6461ffad8d80?w=100'},
    {'rank': 8, 'name': 'VelocityX', 'score': 10500, 'avatar': 'https://images.unsplash.com/photo-1544725176-7c40e5a71c5e?w=100'},
  ];

  static List<NotificationModel> notifications = [
    NotificationModel(
      id: '1',
      title: 'New Track Unlocked!',
      message: 'Thunder Valley is now available for racing.',
      time: DateTime.now().subtract(const Duration(minutes: 30)),
      type: 'unlock',
    ),
    NotificationModel(
      id: '2',
      title: 'Daily Reward',
      message: 'Claim your 500 coins daily reward!',
      time: DateTime.now().subtract(const Duration(hours: 2)),
      type: 'reward',
    ),
    NotificationModel(
      id: '3',
      title: 'Challenge Complete',
      message: 'You completed the Speed Challenge! +1000 XP',
      time: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: true,
      type: 'achievement',
    ),
    NotificationModel(
      id: '4',
      title: 'Friend Request',
      message: 'TurboMax wants to race with you!',
      time: DateTime.now().subtract(const Duration(days: 1)),
      isRead: true,
      type: 'social',
    ),
  ];

  static List<String> difficultyLevels = ['Easy', 'Medium', 'Hard', 'Expert'];
}