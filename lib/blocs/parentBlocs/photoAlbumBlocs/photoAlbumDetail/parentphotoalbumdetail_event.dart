part of 'parentphotoalbumdetail_bloc.dart';

abstract class ParentphotoalbumdetailEvent extends Equatable {
  const ParentphotoalbumdetailEvent();

  @override
  List<Object> get props => [];
}


class ParentphotoalbumdetailSelectionModeOn extends ParentphotoalbumdetailEvent{}

class ParentphotoalbumdetailSelectionModeOff extends ParentphotoalbumdetailEvent{}


class ParentphotoalbumdetailUpdateSelection extends ParentphotoalbumdetailEvent{
  final List<String> selectedImages;

  ParentphotoalbumdetailUpdateSelection(this.selectedImages);

  @override
  List<Object> get props => [selectedImages];

}