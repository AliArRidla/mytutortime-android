part of 'createalbumselectclass_bloc.dart';

abstract class CreatealbumselectclassEvent extends Equatable {
  const CreatealbumselectclassEvent();

  @override
  List<Object> get props => [];
}


class CreatealbumselectclassEventInitial extends CreatealbumselectclassEvent{}


class CreatealbumselectclassUpdateSelectionEvent extends CreatealbumselectclassEvent{
  final List<int> selectedClasses;  
  CreatealbumselectclassUpdateSelectionEvent(this.selectedClasses);

  @override
  List<Object> get props => [selectedClasses];
}


class CreatealbumselectclassCreateAlbum extends CreatealbumselectclassEvent{
  final String albumName;
  final List<int> selectedClassList;
  final List<String> base64ImageList;
  final List<String> imagePathList;
  final int coverImageIndex; 
  final List<dynamic> studentList;

  CreatealbumselectclassCreateAlbum(this.albumName ,this.selectedClassList, this.base64ImageList,this.imagePathList, this.coverImageIndex, this.studentList);

  @override
  List<Object> get props => [selectedClassList, studentList, base64ImageList,imagePathList, coverImageIndex];
}