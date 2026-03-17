import 'package:flutter/material.dart';
import '../models/car_model.dart';
import '../models/track_model.dart';
import '../models/user_model.dart';
import '../models/race_model.dart';
import '../models/notification_model.dart';
import '../data/static_data.dart';

class AppProvider extends ChangeNotifier {
  int _selectedTabIndex = 0;
  String _searchQuery = '';
  CarModel? _selectedCar;
  TrackModel? _selectedTrack;
  String _selectedDifficulty = 'Easy';
  bool _isRacePaused = false;
  int _currentSpeed = 0;
  int _currentLap = 1;
  int _totalLaps = 3;
  double _raceProgress = 0.0;
  int _raceTime = 0;
  double _carPosition = 0.0;
  UserModel _currentUser = StaticData.currentUser;
  List<NotificationModel> _notifications = StaticData.notifications;

  int get selectedTabIndex => _selectedTabIndex;
  String get searchQuery => _searchQuery;
  CarModel? get selectedCar => _selectedCar;
  TrackModel? get selectedTrack => _selectedTrack;
  String get selectedDifficulty => _selectedDifficulty;
  bool get isRacePaused => _isRacePaused;
  int get currentSpeed => _currentSpeed;
  int get currentLap => _currentLap;
  int get totalLaps => _totalLaps;
  double get raceProgress => _raceProgress;
  int get raceTime => _raceTime;
  double get carPosition => _carPosition;
  UserModel get currentUser => _currentUser;
  List<NotificationModel> get notifications => _notifications;

  int get unreadNotificationCount {
    return _notifications.where((n) => !n.isRead).length;
  }

  List<CarModel> get filteredCars {
    if (_searchQuery.isEmpty) return StaticData.cars;
    return StaticData.cars
        .where((car) => car.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  List<TrackModel> get filteredTracks {
    if (_searchQuery.isEmpty) return StaticData.tracks;
    return StaticData.tracks
        .where((track) => track.name.toLowerCase().contains(_searchQuery.toLowerCase()))
        .toList();
  }

  List<CarModel> get unlockedCars {
    return StaticData.cars.where((car) => car.isUnlocked).toList();
  }

  void setSelectedTab(int index) {
    _selectedTabIndex = index;
    notifyListeners();
  }

  void setSearchQuery(String query) {
    _searchQuery = query.trim();
    notifyListeners();
  }

  void selectCar(CarModel car) {
    _selectedCar = car;
    notifyListeners();
  }

  void selectTrack(TrackModel track) {
    _selectedTrack = track;
    _totalLaps = track.laps;
    notifyListeners();
  }

  void setDifficulty(String difficulty) {
    _selectedDifficulty = difficulty;
    notifyListeners();
  }

  bool canStartRace() {
    return _selectedCar != null && _selectedTrack != null;
  }

  void startRace() {
    _isRacePaused = false;
    _currentSpeed = 0;
    _currentLap = 1;
    _raceProgress = 0.0;
    _raceTime = 0;
    _carPosition = 0.0;
    notifyListeners();
  }

  void togglePause() {
    _isRacePaused = !_isRacePaused;
    notifyListeners();
  }

  void accelerate() {
    if (!_isRacePaused && _currentSpeed < 300) {
      _currentSpeed += 10;
      if (_currentSpeed > 300) _currentSpeed = 300;
      notifyListeners();
    }
  }

  void brake() {
    if (!_isRacePaused && _currentSpeed > 0) {
      _currentSpeed -= 15;
      if (_currentSpeed < 0) _currentSpeed = 0;
      notifyListeners();
    }
  }

  void steerLeft() {
    if (!_isRacePaused) {
      _carPosition -= 0.1;
      if (_carPosition < -1.0) _carPosition = -1.0;
      notifyListeners();
    }
  }

  void steerRight() {
    if (!_isRacePaused) {
      _carPosition += 0.1;
      if (_carPosition > 1.0) _carPosition = 1.0;
      notifyListeners();
    }
  }

  void updateRaceProgress() {
    if (!_isRacePaused) {
      _raceProgress += _currentSpeed / 10000;
      if (_raceProgress >= 1.0) {
        _raceProgress = 0.0;
        _currentLap++;
      }
      _raceTime++;
      notifyListeners();
    }
  }

  bool isRaceFinished() {
    return _currentLap > _totalLaps;
  }

  void resetRace() {
    _selectedCar = null;
    _selectedTrack = null;
    _selectedDifficulty = 'Easy';
    _isRacePaused = false;
    _currentSpeed = 0;
    _currentLap = 1;
    _raceProgress = 0.0;
    _raceTime = 0;
    _carPosition = 0.0;
    notifyListeners();
  }

  void updateUserProfile(String name) {
    _currentUser = _currentUser.copyWith(name: name);
    notifyListeners();
  }

  void markNotificationAsRead(String id) {
    final index = _notifications.indexWhere((n) => n.id == id);
    if (index != -1) {
      _notifications[index] = NotificationModel(
        id: _notifications[index].id,
        title: _notifications[index].title,
        message: _notifications[index].message,
        time: _notifications[index].time,
        isRead: true,
        type: _notifications[index].type,
      );
      notifyListeners();
    }
  }

  void markAllNotificationsAsRead() {
    _notifications = _notifications.map((n) => NotificationModel(
      id: n.id,
      title: n.title,
      message: n.message,
      time: n.time,
      isRead: true,
      type: n.type,
    )).toList();
    notifyListeners();
  }

  String formatRaceTime(int seconds) {
    final minutes = seconds ~/ 60;
    final secs = seconds % 60;
    return '${minutes.toString().padLeft(2, '0')}:${secs.toString().padLeft(2, '0')}';
  }
}