part of 'albumdetail_bloc.dart';

abstract class AlbumdetailState extends Equatable {
  const AlbumdetailState();
  
  @override
  List<Object> get props => [];
}

class AlbumdetailInitial extends AlbumdetailState {}


class AlbumdetailDeleteFailed extends AlbumdetailState {
  final String errorMsg;

  AlbumdetailDeleteFailed(this.errorMsg);
  
  @override
  List<Object> get props => [errorMsg];
}

class AlbumdetailDeleteSuccessful extends AlbumdetailState{}