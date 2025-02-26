part of 'parentalbumlisting_bloc.dart';

abstract class ParentalbumlistingState extends Equatable {
  const ParentalbumlistingState();

  @override
  List<Object> get props => [];
}

class ParentalbumlistingInitial extends ParentalbumlistingState {}

class ParentalbumlistingLoading extends ParentalbumlistingState {}

class ParentalbumlistingLoadingError extends ParentalbumlistingState {
  final String errorMsg;

  ParentalbumlistingLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class ParentalbumlistingLoaded extends ParentalbumlistingState {
  // final List<dynamic> albumList;
  final List<dynamic> albumList1;
  final List<dynamic> albumList2;
  final bool hasReachedMax;
  final int totalPages;
  final int currentPageApi;

  ParentalbumlistingLoaded(this.albumList1, this.albumList2, this.hasReachedMax, this.totalPages, this.currentPageApi);
  // ParentalbumlistingLoaded(this.albumList);

  @override
  List<Object> get props => [albumList1, albumList2, hasReachedMax];
  // List<Object> get props => [albumList];
}
