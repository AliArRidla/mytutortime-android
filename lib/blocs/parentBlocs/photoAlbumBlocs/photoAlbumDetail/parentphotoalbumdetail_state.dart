part of 'parentphotoalbumdetail_bloc.dart';

abstract class ParentphotoalbumdetailState extends Equatable {
  const ParentphotoalbumdetailState();
  
  @override
  List<Object> get props => [];
}

class ParentphotoalbumdetailInitial extends ParentphotoalbumdetailState {}

class ParentphotoalbumdetailSelectionModeActivated extends ParentphotoalbumdetailState {}

class ParentphotoalbumdetailSelectionModeDeactivated extends ParentphotoalbumdetailState {}

class ParentphotoalbumdetailSelectionRefresh extends ParentphotoalbumdetailState {}

class ParentphotoalbumdetailSelectionUpdated extends ParentphotoalbumdetailState {
  final List<String> updatedSelectedImages;

  ParentphotoalbumdetailSelectionUpdated(this.updatedSelectedImages);

  @override
  List<Object> get props => [updatedSelectedImages];

}

