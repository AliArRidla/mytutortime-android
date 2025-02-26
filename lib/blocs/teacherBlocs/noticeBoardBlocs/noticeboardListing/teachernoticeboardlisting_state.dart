part of 'teachernoticeboardlisting_bloc.dart';

abstract class TeachernoticeboardlistingState extends Equatable {
  const TeachernoticeboardlistingState();

  @override
  List<Object> get props => [];
}

class TeachernoticeboardlistingInitial extends TeachernoticeboardlistingState {}

class TeachernoticeboardlistingLoading extends TeachernoticeboardlistingState {}

class TeachernoticeboardlistingLoadingError extends TeachernoticeboardlistingState {
  final String errorMsg;

  TeachernoticeboardlistingLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class TeachernoticeboardlistingLoaded extends TeachernoticeboardlistingState {
  final List<dynamic> myData;
  // final List<dynamic> othersData;

  // TeachernoticeboardlistingLoaded(this.myData, this.othersData);
  TeachernoticeboardlistingLoaded(this.myData);

  @override
  // List<Object> get props => [myData, othersData];
  List<Object> get props => [myData];
}

class TeachernoticeboardlistingLoadedMore extends TeachernoticeboardlistingState {
  final String dataType;
  final List<dynamic> newMydata;
  final List<dynamic> newOthersData;
  TeachernoticeboardlistingLoadedMore(this.dataType, this.newMydata, this.newOthersData);

  @override
  List<Object> get props => [dataType, newMydata, newOthersData];
}

class TeachernoticeboardlistingRefreshState extends TeachernoticeboardlistingState {}
