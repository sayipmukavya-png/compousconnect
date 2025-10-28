import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/club_card.dart';
import '../widgets/event_card.dart';
import '../constants/colors.dart';

class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final clubs = provider.clubs;
    final events = provider.events;

    return Scaffold(
      appBar: AppBar(
        title: Text('Campus Connect'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/notifications'), icon: Icon(Icons.notifications)),
          IconButton(onPressed: () => Navigator.pushNamed(context, '/profile'), icon: Icon(Icons.person)),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          // pull-to-refresh: for mock nothing to do
        },
        child: ListView(
          padding: EdgeInsets.all(12),
          children: [
            Text('Clubs', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            SizedBox(
              height: 170,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: clubs.length,
                separatorBuilder: (_, __) => SizedBox(width: 10),
                itemBuilder: (context, i) => ClubCard(
                  club: clubs[i],
                  onTap: () => Navigator.pushNamed(context, '/clubDetail', arguments: {'id': clubs[i].id}),
                ),
              ),
            ),
            SizedBox(height: 12),
            Text('Upcoming Events', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ...events.map((e) => EventCard(
              event: e,
              onTap: () {},
              onInterested: () => provider.toggleInterestedEvent(e.id),
            )),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/events'),
        child: Icon(Icons.event),
      ),
      bottomNavigationBar: BottomNavigationBar(
        onTap: (idx) {
          if (idx == 0) Navigator.pushReplacementNamed(context, '/home');
          if (idx == 1) Navigator.pushNamed(context, '/clubs');
          if (idx == 2) Navigator.pushNamed(context, '/chat');
          if (idx == 3) Navigator.pushNamed(context, '/profile');
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.group), label: 'Clubs'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
        ],
      ),
    );
  }
}
