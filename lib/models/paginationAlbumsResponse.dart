import 'package:mytutortime/models/album.dart';

class PaginatedAlbumsResponse {
  final int currentPage;
  final List<Album> albums;
  final int lastPage;
  final int total;

  PaginatedAlbumsResponse({
    required this.currentPage,
    required this.albums,
    required this.lastPage,
    required this.total,
  });

  factory PaginatedAlbumsResponse.fromJson(Map<String, dynamic> json) {
    return PaginatedAlbumsResponse(
      currentPage: json['current_page'],
      albums: (json['data'] as List)
          .map((albumJson) => Album.fromJson(albumJson))
          .toList(),
      lastPage: json['last_page'],
      total: json['total'],
    );
  }
}
