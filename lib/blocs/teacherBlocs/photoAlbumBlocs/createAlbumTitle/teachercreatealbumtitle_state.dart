part of 'teachercreatealbumtitle_bloc.dart';

abstract class TeachercreatealbumtitleState extends Equatable {
  const TeachercreatealbumtitleState();
  
  @override
  List<Object> get props => [];
}

class TeachercreatealbumtitleInitial extends TeachercreatealbumtitleState {}

class TeachercreatealbumtitleUpdated extends TeachercreatealbumtitleState {
  final String albumtitle;

  TeachercreatealbumtitleUpdated(this.albumtitle);

  @override
  List<Object> get props => [albumtitle];
}