part of 'teachercreatenoticeselectclass_bloc.dart';

abstract class TeachercreatenoticeselectclassEvent extends Equatable {
  const TeachercreatenoticeselectclassEvent();

  @override
  List<Object> get props => [];
}


class TeachercreatenoticeselectclassInit extends TeachercreatenoticeselectclassEvent{}


class TeachercreatenoticeselectclassUpdateSelection extends TeachercreatenoticeselectclassEvent{
  final List<int> selectedClasses;

  TeachercreatenoticeselectclassUpdateSelection(this.selectedClasses);

  @override
  List<Object> get props => [selectedClasses];
}