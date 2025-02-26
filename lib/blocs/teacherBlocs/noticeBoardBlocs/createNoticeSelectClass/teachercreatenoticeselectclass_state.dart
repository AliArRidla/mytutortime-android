part of 'teachercreatenoticeselectclass_bloc.dart';

abstract class TeachercreatenoticeselectclassState extends Equatable {
  const TeachercreatenoticeselectclassState();
  
  @override
  List<Object> get props => [];
}

class TeachercreatenoticeselectclassInitial extends TeachercreatenoticeselectclassState {}

class TeachercreatenoticeselectclassLoading extends TeachercreatenoticeselectclassState {}


class TeachercreatenoticeselectclassLoadingError extends TeachercreatenoticeselectclassState {
  final String errorMsg;

  TeachercreatenoticeselectclassLoadingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];

}


class TeachercreatenoticeselectclassLoaded extends TeachercreatenoticeselectclassState{
  final List<dynamic> classList;
  
  TeachercreatenoticeselectclassLoaded(this.classList);

  @override
  List<Object> get props => [classList];

}

class TeachercreatenoticeselectclassListRefresh extends TeachercreatenoticeselectclassState{}

class TeachercreatenoticeselectclassSelectionUpdated extends TeachercreatenoticeselectclassState{
  final List<int> selectedClassList;
  
  TeachercreatenoticeselectclassSelectionUpdated(this.selectedClassList);

  @override
  List<Object> get props => [selectedClassList];

}
