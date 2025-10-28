class EventModel {
  final String id;
  final String title;
  final String clubId;
  final DateTime dateTime;
  final String imageUrl;
  final String location;
  final String description;
  bool interested;

  EventModel({
    required this.id,
    required this.title,
    required this.clubId,
    required this.dateTime,
    this.imageUrl = '',
    this.location = '',
    this.description = '',
    this.interested = false,
  });
}
