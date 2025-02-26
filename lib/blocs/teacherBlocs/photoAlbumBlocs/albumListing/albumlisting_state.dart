part of 'albumlisting_bloc.dart';

abstract class AlbumlistingState extends Equatable {
  const AlbumlistingState();
  
  @override
  List<Object> get props => [];
}

class AlbumlistingInitial extends AlbumlistingState {}


class AlbumlistingLoading extends AlbumlistingState{}


class AlbumlistingLoadingError extends AlbumlistingState{
  final String errorMsg;

  AlbumlistingLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class AlbumlistingLoaded extends AlbumlistingState{
  final List<dynamic> photoAlbums;

  AlbumlistingLoaded(this.photoAlbums);

  @override
  List<Object> get props => [photoAlbums];
}