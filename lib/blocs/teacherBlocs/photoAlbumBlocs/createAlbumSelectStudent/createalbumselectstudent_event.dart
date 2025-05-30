part of 'createalbumselectstudent_bloc.dart';

abstract class CreatealbumselectstudentEvent extends Equatable {
  const CreatealbumselectstudentEvent();

  @override
  List<Object> get props => [];
}


class CreatealbumselectstudentEventInitial extends CreatealbumselectstudentEvent{}



class CreatealbumselectstudentUpdateSelectionEvent extends CreatealbumselectstudentEvent{
  final List<int> selectedStudent;

  CreatealbumselectstudentUpdateSelectionEvent(this.selectedStudent);

  @override
  List<Object> get props => [selectedStudent];
}


class CreatealbumselectstudentCreateAlbum extends CreatealbumselectstudentEvent{
  final String albumName;
  final List<int> selectedClassList;
  final List<int> selectedStudentList;
  final List<String> base64ImageList;
  final List<String> imagePathList;
  final int coverImageIndex; 

  CreatealbumselectstudentCreateAlbum(this.albumName ,this.selectedClassList, this.selectedStudentList, this.base64ImageList,this.imagePathList, this.coverImageIndex);

  @override
  List<Object> get props => [selectedClassList,selectedStudentList,base64ImageList,imagePathList, coverImageIndex];
}


class CreatealbumselectstudentEventInitialWithClass extends CreatealbumselectstudentEvent {
  final List<int> selectedClasses;
  CreatealbumselectstudentEventInitialWithClass(this.selectedClasses);

  @override
  List<Object> get props => [selectedClasses];
}

