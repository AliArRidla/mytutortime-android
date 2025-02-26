part of 'teachercreatenoticeform_bloc.dart';

abstract class TeachercreatenoticeformEvent extends Equatable {
  const TeachercreatenoticeformEvent();

  @override
  // List<Object?> get props => [];
  List<Object> get props => [];
}



class TeachercreatenoticeUpdateformFields extends TeachercreatenoticeformEvent{
  final String title;
  final String description;
  TeachercreatenoticeUpdateformFields(this.title, this.description);

  @override
  List<Object> get props => [title, description];

}


class TeachercreatenoticeUpdateImageList extends TeachercreatenoticeformEvent{
  final List<String> selectedImagePaths;

  TeachercreatenoticeUpdateImageList(this.selectedImagePaths);

  @override
  List<Object> get props => [selectedImagePaths];
}


class TeachercreatenoticeFileSelectionUpdated extends TeachercreatenoticeformEvent{
  final Map<dynamic,dynamic> file;

  TeachercreatenoticeFileSelectionUpdated(this.file);

  @override
  List<Object> get props => [file];
}

class TeachercreatenoticeSubmit extends TeachercreatenoticeformEvent{
  final String title;
  final String description;
  final List<String> imageList;
  final Map<dynamic,dynamic> file;
  final List<int> classList;

  TeachercreatenoticeSubmit(this.title, this.description, this.imageList, this.file, this.classList);

  @override
  List<Object> get props => [title,description,imageList,file,classList];

}