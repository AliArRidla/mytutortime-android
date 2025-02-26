import 'package:mytutortime/models/albumImage.dart';

class Album {
  final int id;
  final String title;
  final String? albumCover;
  final List<String> schoolCodes;
  final int createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  final String schoolName;
  final String className;
  final List<AlbumImage> albumImages;

  Album({
    required this.id,
    required this.title,
    this.albumCover,
    required this.schoolCodes,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.schoolName,
    required this.className,
    required this.albumImages,
  });

  factory Album.fromJson(Map<String, dynamic> json) {
    return Album(
      id: json['id'],
      title: json['title'],
      albumCover: json['album_cover'],
      schoolCodes: List<String>.from(json['school_codes']),
      createdBy: json['created_by'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
      schoolName: json['school_name'],
      className: json['class_name'],
      albumImages: (json['album_images'] as List)
          .map((imageJson) => AlbumImage.fromJson(imageJson))
          .toList(),
    );
  }
}
