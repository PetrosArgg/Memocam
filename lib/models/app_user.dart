class AppUser {
  final String id;
  final String username;
  final String displayName;
  final List<String> friendIds;

  const AppUser({
    required this.id,
    required this.username,
    required this.displayName,
    this.friendIds = const [],
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'username': username,
        'displayName': displayName,
        'friendIds': friendIds.join(','),
      };

  factory AppUser.fromMap(Map<String, dynamic> map) {
    final raw = (map['friendIds'] as String?) ?? '';
    return AppUser(
      id: map['id'] as String,
      username: map['username'] as String,
      displayName: map['displayName'] as String,
      friendIds: raw.isEmpty ? [] : raw.split(','),
    );
  }
}
