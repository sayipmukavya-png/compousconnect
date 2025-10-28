import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';

class NotificationsScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final notes = provider.notifications;

    return Scaffold(
      appBar: AppBar(
        title: Text('Notifications'),
        actions: [
          TextButton(onPressed: () => provider.markAllNotificationsRead(), child: Text('Mark all', style: TextStyle(color: Colors.white))),
        ],
      ),
      body: ListView.builder(
        itemCount: notes.length,
        itemBuilder: (context, i) {
          final n = notes[i];
          return ListTile(
            leading: Icon(Icons.notifications),
            title: Text(n),
            subtitle: Text('Just now'),
          );
        },
      ),
    );
  }
}
