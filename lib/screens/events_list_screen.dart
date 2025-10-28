import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/app_provider.dart';
import '../widgets/event_card.dart';

class EventsListScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<AppProvider>(context);
    final events = provider.events;

    return Scaffold(
      appBar: AppBar(title: Text('Events')),
      body: Padding(
        padding: EdgeInsets.all(12),
        child: ListView.builder(
          itemCount: events.length,
          itemBuilder: (context, i) {
            final e = events[i];
            return EventCard(
              event: e,
              onTap: () { /* open details */ },
              onInterested: () => provider.toggleInterestedEvent(e.id),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {}, child: Icon(Icons.add),
      ),
    );
  }
}
