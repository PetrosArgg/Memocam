class MemoryPhoto {
  final String id;
  final String title;
  final String locationName;
  final DateTime capturedAt;
  final String beforeImagePath;
  final String? afterImagePath;
  final String authorId;
  final String? albumId;
  final bool isLiked;

  const MemoryPhoto({
    required this.id,
    required this.title,
    required this.locationName,
    required this.capturedAt,
    required this.beforeImagePath,
    this.afterImagePath,
    required this.authorId,
    this.albumId,
    this.isLiked = false,
  });

  MemoryPhoto copyWith({
    String? title,
    String? albumId,
    String? afterImagePath,
    bool? isLiked,
  }) {
    return MemoryPhoto(
      id: id,
      title: title ?? this.title,
      locationName: locationName,
      capturedAt: capturedAt,
      beforeImagePath: beforeImagePath,
      afterImagePath: afterImagePath ?? this.afterImagePath,
      authorId: authorId,
      albumId: albumId ?? this.albumId,
      isLiked: isLiked ?? this.isLiked,
    );
  }

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'locationName': locationName,
        'capturedAt': capturedAt.toIso8601String(),
        'beforeImagePath': beforeImagePath,
        'afterImagePath': afterImagePath,
        'authorId': authorId,
        'albumId': albumId,
        'isLiked': isLiked ? 1 : 0,
      };

  factory MemoryPhoto.fromMap(Map<String, dynamic> map) => MemoryPhoto(
        id: map['id'] as String,
        title: map['title'] as String,
        locationName: map['locationName'] as String,
        capturedAt: DateTime.parse(map['capturedAt'] as String),
        beforeImagePath: map['beforeImagePath'] as String,
        afterImagePath: map['afterImagePath'] as String?,
        authorId: map['authorId'] as String,
        albumId: map['albumId'] as String?,
        isLiked: (map['isLiked'] as int? ?? 0) == 1,
      );
}
