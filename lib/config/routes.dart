import 'package:flutter/material.dart';
import '../screens/splash_screen.dart';
import '../screens/dashboard_screen.dart';
import '../screens/race_setup_screen.dart';
import '../screens/race_gameplay_screen.dart';
import '../screens/user_profile_screen.dart';
import '../screens/edit_profile_screen.dart';

class AppRoutes {
  static const String splash = '/';
  static const String dashboard = '/dashboard';
  static const String raceSetup = '/race-setup';
  static const String raceGameplay = '/race-gameplay';
  static const String userProfile = '/user-profile';
  static const String editProfile = '/edit-profile';

  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case splash:
        return MaterialPageRoute(builder: (_) => const SplashScreen());
      case dashboard:
        return MaterialPageRoute(builder: (_) => const DashboardScreen());
      case raceSetup:
        return MaterialPageRoute(builder: (_) => const RaceSetupScreen());
      case raceGameplay:
        return MaterialPageRoute(builder: (_) => const RaceGameplayScreen());
      case userProfile:
        return MaterialPageRoute(builder: (_) => const UserProfileScreen());
      case editProfile:
        return MaterialPageRoute(builder: (_) => const EditProfileScreen());
      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(
            body: Center(
              child: Text('No route defined for ${settings.name}'),
            ),
          ),
        );
    }
  }
}