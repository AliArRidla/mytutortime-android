part of 'teachernoticeboardlisting_bloc.dart';

abstract class TeachernoticeboardlistingEvent extends Equatable {
  const TeachernoticeboardlistingEvent();

  @override
  List<Object> get props => [];
}

class TeachernoticeboardlistingInitialEvent extends TeachernoticeboardlistingEvent {}

class TeachernoticeboardlistingLoadingMoreEvent extends TeachernoticeboardlistingEvent {
  final String dataType;
  final int lastItemId;
  TeachernoticeboardlistingLoadingMoreEvent(this.dataType, this.lastItemId);
  @override
  List<Object> get props => [dataType];
}
