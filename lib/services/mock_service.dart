import '../models/club_model.dart';
import '../models/event_model.dart';
import '../models/user_model.dart';

class MockService {
  // Mock logged in user
  static final UserModel currentUser = UserModel(
    id: 'user_1',
    name: 'Asha Rao',
    email: 'asha.rao@campus.edu',
    department: 'Computer Science',
    avatarUrl: '',
    bio: 'CS undergrad • Loves hackathons & photography',
  );

  static List<ClubModel> getClubs() {
    return [
      ClubModel(
        id: 'club_tech',
        name: 'Tech Club',
        category: 'Tech',
        bannerUrl: '',
        description: 'We build software, host workshops and hackathons.',
        members: 150,
        joined: true,
      ),
      ClubModel(
        id: 'club_culture',
        name: 'Cultural Club',
        category: 'Cultural',
        bannerUrl: '',
        description: 'Celebrating arts, music and traditions.',
        members: 85,
      ),
      ClubModel(
        id: 'club_sports',
        name: 'Sports Club',
        category: 'Sports',
        description: 'Weekly training & inter-college matches.',
        members: 120,
      ),
    ];
  }

  static List<EventModel> getEvents() {
    return [
      EventModel(
        id: 'event_1',
        title: 'Campus Hackathon',
        clubId: 'club_tech',
        dateTime: DateTime.now().add(Duration(days: 5)),
        imageUrl: '',
        location: 'Main Auditorium',
        description: '24-hour hackathon with prizes.',
      ),
      EventModel(
        id: 'event_2',
        title: 'Cultural Fest',
        clubId: 'club_culture',
        dateTime: DateTime.now().add(Duration(days: 12)),
        location: 'Open Grounds',
        description: 'Music & dance performances.',
      ),
    ];
  }
}
