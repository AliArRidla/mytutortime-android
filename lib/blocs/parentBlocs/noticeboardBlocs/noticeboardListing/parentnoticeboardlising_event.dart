part of 'parentnoticeboardlising_bloc.dart';

abstract class ParentnoticeboardlisingEvent extends Equatable {
  const ParentnoticeboardlisingEvent();

  @override
  List<Object> get props => [];
}


class ParentnoticeboardlisingInitEvent extends ParentnoticeboardlisingEvent{

}

class ParentnoticeboardlisingForm extends ParentnoticeboardlisingEvent {
  final int formId;
  
  ParentnoticeboardlisingForm(this.formId);

  @override
  List<Object> get props => [formId];
}