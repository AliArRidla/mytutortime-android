part of 'teacherhome_bloc.dart';

abstract class TeacherhomeState extends Equatable {
  const TeacherhomeState();
  
  @override
  List<Object> get props => [];
}

class TeacherhomeInitial extends TeacherhomeState {}

class TeacherhomeLoading extends TeacherhomeState {}

class TeacherhomeLoaded extends TeacherhomeState {
  final List<dynamic> classList;

  TeacherhomeLoaded(this.classList);

  @override 
  List<Object> get props => [classList];

}

class TeacherhomeloadingError extends TeacherhomeState {
  final String error;
  TeacherhomeloadingError(this.error);

  @override
  List<Object> get props => [error];

}

