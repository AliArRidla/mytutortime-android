class AlbumImage {
  final int id;
  final String imageUrl;
  final int imageSize;
  final int albumId;
  final DateTime createdAt;
  final DateTime updatedAt;

  AlbumImage({
    required this.id,
    required this.imageUrl,
    required this.imageSize,
    required this.albumId,
    required this.createdAt,
    required this.updatedAt,
  });

  factory AlbumImage.fromJson(Map<String, dynamic> json) {
    return AlbumImage(
      id: json['id'],
      imageUrl: json['image_url'],
      imageSize: json['image_size'],
      albumId: json['album_id'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }
}
