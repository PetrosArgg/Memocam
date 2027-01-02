class Album {
  final String id;
  final String title;
  final String ownerId;
  final String? coverImagePath;

  const Album({
    required this.id,
    required this.title,
    required this.ownerId,
    this.coverImagePath,
  });

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'ownerId': ownerId,
        'coverImagePath': coverImagePath,
      };

  factory Album.fromMap(Map<String, dynamic> map) => Album(
        id: map['id'] as String,
        title: map['title'] as String,
        ownerId: map['ownerId'] as String,
        coverImagePath: map['coverImagePath'] as String?,
      );
}
