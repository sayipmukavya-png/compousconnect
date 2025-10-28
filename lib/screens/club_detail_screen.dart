import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../constants/colors.dart';

class ClubDetailScreen extends StatelessWidget {
  final String? clubId;

  const ClubDetailScreen({this.clubId});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final club = provider.clubs
        .firstWhere((c) => c.id == (clubId ?? provider.clubs.first.id));

    return Scaffold(
      appBar: AppBar(
        title: Text(club.name),
        actions: [
          IconButton(
            icon: Icon(Icons.message),
            onPressed: () {
              // Navigate to chat with club
              Navigator.pushNamed(context, '/chat');
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Club banner
            Container(
              height: 180,
              width: double.infinity,
              color: AppColors.primary.withOpacity(0.2),
              child: Center(
                child: Text(
                  club.name,
                  style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary),
                ),
              ),
            ),
            SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('About',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  SizedBox(height: 8),
                  Text(club.description),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      ElevatedButton(
                        onPressed: () {
                          provider.toggleJoinClub(club.id);
                        },
                        child: Text(club.joined ? 'Joined' : 'Join Club'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                              club.joined ? Colors.grey : AppColors.accent,
                        ),
                      ),
                      SizedBox(width: 12),
                      OutlinedButton(
                        onPressed: () {
                          Navigator.pushNamed(context, '/chat');
                        },
                        child: Text('Message'),
                      ),
                    ],
                  ),
                  SizedBox(height: 24),
                  Text('Upcoming Events',
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                  SizedBox(height: 8),
                  ...provider.events
                      .where((e) => e.clubId == club.id)
                      .map((event) => Card(
                            elevation: 2,
                            margin: EdgeInsets.symmetric(vertical: 6),
                            child: ListTile(
                              title: Text(event.title),
                              subtitle: Text(
                                  '${event.location} • ${event.dateTime.month}/${event.dateTime.day}'),
                              trailing: IconButton(
                                icon: Icon(
                                  event.interested
                                      ? Icons.star
                                      : Icons.star_border,
                                  color: event.interested
                                      ? AppColors.accent
                                      : Colors.grey,
                                ),
                                onPressed: () {
                                  provider.toggleInterestedEvent(event.id);
                                },
                              ),
                            ),
                          )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
