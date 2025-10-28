class ClubModel {
  final String id;
  final String name;
  final String category;
  final String bannerUrl;
  final String description;
  final int members;
  final bool joined;

  ClubModel({
    required this.id,
    required this.name,
    this.category = 'General',
    this.bannerUrl = '',
    this.description = '',
    this.members = 0,
    this.joined = false,
  });

  ClubModel copyWith({bool? joined}) {
    return ClubModel(
      id: id,
      name: name,
      category: category,
      bannerUrl: bannerUrl,
      description: description,
      members: members,
      joined: joined ?? this.joined,
    );
  }
}
