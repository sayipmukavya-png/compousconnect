import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/club_card.dart';
import '../constants/colors.dart';

class ClubsListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final clubs = provider.clubs;

    return Scaffold(
      appBar: AppBar(
        title: Text('Clubs'),
        actions: [
          IconButton(onPressed: () => Navigator.pushNamed(context, '/settings'), icon: Icon(Icons.settings))
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Column(
          children: [
            TextField(
              decoration: InputDecoration(prefixIcon: Icon(Icons.search), hintText: 'Search clubs', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12))),
            ),
            SizedBox(height: 12),
            Expanded(
              child: GridView.builder(
                itemCount: clubs.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 0.77, crossAxisSpacing: 10, mainAxisSpacing: 10),
                itemBuilder: (context, i) {
                  final club = clubs[i];
                  return ClubCard(
                    club: club,
                    onTap: () => Navigator.pushNamed(context, '/clubDetail', arguments: {'id': club.id}),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () { /* create club */ },
        child: Icon(Icons.add),
      ),
    );
  }
}
