part of 'teacherhome_bloc.dart';

abstract class TeacherhomeEvent extends Equatable {
  const TeacherhomeEvent();

  @override
  List<Object> get props => [];
}

class InitialTeacherHome extends TeacherhomeEvent {
  
}

// class RefreshClassList extends TeacherhomeEvent{}

class RefreshClassListGo extends TeacherhomeEvent {}
