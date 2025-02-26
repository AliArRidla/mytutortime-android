part of 'parentalbumlisting_bloc.dart';

abstract class ParentalbumlistingEvent extends Equatable {
  const ParentalbumlistingEvent();

  @override
  List<Object> get props => [];
}



class ParentalbumlistingInit extends ParentalbumlistingEvent{}

// for handling more
class ParentalbumlistingFetchMore extends ParentalbumlistingEvent {}

class ParentalbumlistingFetchPage extends ParentalbumlistingEvent {
  final int page;

  const ParentalbumlistingFetchPage({required this.page});

  @override
  List<Object> get props => [page];
}
