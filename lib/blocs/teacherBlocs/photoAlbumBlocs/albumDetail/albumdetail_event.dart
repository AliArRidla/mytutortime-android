part of 'albumdetail_bloc.dart';

abstract class AlbumdetailEvent extends Equatable {
  const AlbumdetailEvent();

  @override
  List<Object> get props => [];
}


class AlbumdetailEventDeleteAlbum extends AlbumdetailEvent{
  final int albumId;
  AlbumdetailEventDeleteAlbum(this.albumId);

  @override
  List<Object> get props => [albumId];
}