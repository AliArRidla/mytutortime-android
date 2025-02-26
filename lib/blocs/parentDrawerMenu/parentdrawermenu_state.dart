part of 'parentdrawermenu_bloc.dart';

abstract class ParentdrawermenuState extends Equatable {
  const ParentdrawermenuState();
  
  @override
  List<Object> get props => [];
}

class ParentdrawermenuInitial extends ParentdrawermenuState {}


class ParentdrawerLoadChildrenFailed extends ParentdrawermenuState {

  final String errorMsg;

  ParentdrawerLoadChildrenFailed(this.errorMsg);
   @override
  List<Object> get props => [errorMsg];
}

class ParentdraweChildrenLoaded extends ParentdrawermenuState {
  final List<Child> children;
  ParentdraweChildrenLoaded(this.children);

  @override
  List<Object> get props => [children];
}
