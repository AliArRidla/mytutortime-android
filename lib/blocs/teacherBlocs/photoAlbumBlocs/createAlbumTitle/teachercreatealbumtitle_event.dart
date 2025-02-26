part of 'teachercreatealbumtitle_bloc.dart';

abstract class TeachercreatealbumtitleEvent extends Equatable {
  const TeachercreatealbumtitleEvent();

  @override
  List<Object> get props => [];
}


class TeachercreatealbumtitleChanged extends TeachercreatealbumtitleEvent{
  final String albumTitle;

  TeachercreatealbumtitleChanged(this.albumTitle);

  @override
  List<Object> get props => [albumTitle];
}