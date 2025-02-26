part of 'parentnoticeboardlising_bloc.dart';

abstract class ParentnoticeboardlisingState extends Equatable {
  const ParentnoticeboardlisingState();
  
  @override
  List<Object> get props => [];
}

class ParentnoticeboardlisingInitial extends ParentnoticeboardlisingState {}

class ParentnoticeboardlistingLoading extends ParentnoticeboardlisingState{}

class ParentnoticeboardlistingLoadingError extends ParentnoticeboardlisingState{
  final String errorMsg;

  ParentnoticeboardlistingLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class ParentnoticeboardlistingLoaded extends ParentnoticeboardlisingState{
  final List<dynamic> notices;

  ParentnoticeboardlistingLoaded(this.notices);

  @override
  List<Object> get props => [notices];
}


class ParentnoticeboardlistingLoadedForm extends ParentnoticeboardlisingState{
  final List<dynamic> noticesForm;  
  ParentnoticeboardlistingLoadedForm(this.noticesForm);

  @override
  List<Object> get props => [noticesForm];
}