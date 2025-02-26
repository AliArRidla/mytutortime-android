part of 'teacherguest_bloc.dart';

abstract class TeacherguestState extends Equatable {
  const TeacherguestState();
  
  @override
  List<Object> get props => [];
}

class TeacherguestInitial extends TeacherguestState {}

class TeacherguestLoading extends TeacherguestState {}

class TeacherguestError extends TeacherguestState {
  final String error;

  TeacherguestError(this.error);

  @override 
  List<Object> get props => [error];
}


class TeacherguestLoaded extends TeacherguestState{
    final List<dynamic> studentList;
    TeacherguestLoaded(this.studentList);

    @override 
    List<Object> get props => [studentList];
}
