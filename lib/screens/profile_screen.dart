import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class ProfileScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final user = provider.user;

    return Scaffold(
      appBar: AppBar(title: Text('Profile')),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          children: [
            CircleAvatar(radius: 40, child: Text(user.name.substring(0,1))),
            SizedBox(height: 12),
            Text(user.name, style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            Text(user.department, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 12),
            Text(user.bio),
            SizedBox(height: 18),
            ElevatedButton(onPressed: () => Navigator.pushNamed(context, '/settings'), child: Text('Edit Profile')),
            SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _stat('Clubs', provider.clubs.where((c) => c.joined).length.toString()),
                _stat('Events', provider.events.where((e) => e.interested).length.toString()),
                _stat('Posts', '12'),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _stat(String title, String value) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
        Text(title, style: TextStyle(color: Colors.grey)),
      ],
    );
  }
}
