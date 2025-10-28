import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/home_screen.dart';
import 'screens/clubs_list_screen.dart';
import 'screens/club_detail_screen.dart';
import 'screens/events_list_screen.dart';
import 'screens/chat_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/notifications_screen.dart';
import 'screens/settings_screen.dart';

class AppRouter {
  static Route<dynamic> generate(RouteSettings settings) {
    switch (settings.name) {
      case '/':
        return MaterialPageRoute(builder: (_) => SplashScreen());
      case '/auth':
        return MaterialPageRoute(builder: (_) => AuthScreen());
      case '/home':
        return MaterialPageRoute(builder: (_) => HomeScreen());
      case '/clubs':
        return MaterialPageRoute(builder: (_) => ClubsListScreen());
      case '/clubDetail':
        final args = settings.arguments as Map<String, dynamic>?;
        return MaterialPageRoute(builder: (_) => ClubDetailScreen(clubId: args?['id']));
      case '/events':
        return MaterialPageRoute(builder: (_) => EventsListScreen());
      case '/chat':
        return MaterialPageRoute(builder: (_) => ChatScreen());
      case '/profile':
        return MaterialPageRoute(builder: (_) => ProfileScreen());
      case '/notifications':
        return MaterialPageRoute(builder: (_) => NotificationsScreen());
      case '/settings':
        return MaterialPageRoute(builder: (_) => SettingsScreen());
      default:
        return MaterialPageRoute(builder: (_) => SplashScreen());
    }
  }
}
