import 'package:flutter/material.dart';
import '../models/event_model.dart';
import '../constants/colors.dart';

class EventCard extends StatelessWidget {
  final EventModel event;
  final VoidCallback onTap;
  final VoidCallback onInterested;

  const EventCard({required this.event, required this.onTap, required this.onInterested});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: ListTile(
        onTap: onTap,
        contentPadding: EdgeInsets.all(12),
        title: Text(event.title, style: TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text('${event.location} • ${event.dateTime.toLocal()}'.split(' ')[0]),
        trailing: IconButton(
          icon: Icon(event.interested ? Icons.star : Icons.star_border),
          color: event.interested ? AppColors.accent : Colors.grey,
          onPressed: onInterested,
        ),
      ),
    );
  }
}
