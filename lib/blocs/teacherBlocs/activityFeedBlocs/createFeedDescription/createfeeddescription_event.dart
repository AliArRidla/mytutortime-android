part of 'createfeeddescription_bloc.dart';

abstract class CreatefeeddescriptionEvent extends Equatable {
  const CreatefeeddescriptionEvent();

  @override
  List<Object> get props => [];
}



class CreatefeeddescriptionEventInitial extends CreatefeeddescriptionEvent{}

class CreatefeeddescriptionEventUpdateTags extends CreatefeeddescriptionEvent{
 final List<String> selectedTags;

  CreatefeeddescriptionEventUpdateTags(this.selectedTags);

  @override
  List<Object> get props => [selectedTags];

}


// class Createfeed
class CreatefeeddescriptionEventPostFeed extends CreatefeeddescriptionEvent{
  final List<String> selectedImages;
  final String description;

  final List<String> selectedTags;
  // final List<int> selectedStudents;
  final List<dynamic> selectedStudents;
  final String className;

  CreatefeeddescriptionEventPostFeed(this.selectedImages, this.description, this.selectedTags, this.selectedStudents, this.className);

  @override
  List<Object> get props => [selectedImages,description,selectedTags,selectedStudents,className];

}