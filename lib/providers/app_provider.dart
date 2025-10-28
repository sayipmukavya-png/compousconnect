import 'package:flutter/material.dart';
import '../models/club_model.dart';
import '../models/event_model.dart';
import '../models/user_model.dart';
import '../services/mock_service.dart';

class AppProvider extends ChangeNotifier {
  UserModel user = MockService.currentUser;
  List<ClubModel> clubs = MockService.getClubs();
  List<EventModel> events = MockService.getEvents();
  List<String> notifications = [
    'Your club join request approved.',
    'Reminder: Campus Hackathon in 5 days.',
  ];

  void toggleJoinClub(String clubId) {
    clubs = clubs.map((c) {
      if (c.id == clubId) {
        return c.copyWith(joined: !c.joined);
      }
      return c;
    }).toList();
    notifyListeners();
  }

  void toggleInterestedEvent(String eventId) {
    for (var e in events) {
      if (e.id == eventId) {
        e.interested = !e.interested;
        break;
      }
    }
    notifyListeners();
  }

  void markAllNotificationsRead() {
    notifications.clear();
    notifyListeners();
  }

  // Update profile
  void updateBio(String bio) {
    user.bio = bio;
    notifyListeners();
  }
}
