part of 'teacheractivityfeed_bloc.dart';

abstract class TeacheractivityfeedState extends Equatable {
  const TeacheractivityfeedState();

  @override
  List<Object> get props => [];
}

class TeacheractivityfeedInitial extends TeacheractivityfeedState {}
 
class TeacheractivityfeedLoading extends TeacheractivityfeedState {}

class TeacheractivityfeedLoadingError extends TeacheractivityfeedState {
  final errorMsg;
  TeacheractivityfeedLoadingError(this.errorMsg);
  @override
  List<Object> get props => [errorMsg];
}

class TeacheractivityfeedLoaded extends TeacheractivityfeedState {
  final List<dynamic> activityFeeds;
  
  TeacheractivityfeedLoaded(this.activityFeeds);

  @override
  List<Object> get props => [activityFeeds];
}

//step 2 - pass to select class page
// class TeacheractivityfeedSelectClass extends TeacheractivityfeedState{}
class TeacheractivityfeedSelectClassError extends TeacheractivityfeedState {
  final String error;

  TeacheractivityfeedSelectClassError(this.error);

  @override
  List<Object> get props => [error];
}
class TeacheractivityfeedSelectClassLoaded extends TeacheractivityfeedState {
  final List<String> selectedImages;
  final List<String> selectedImagePaths;
  final List<dynamic> classList;

  TeacheractivityfeedSelectClassLoaded(this.classList, this.selectedImages, this.selectedImagePaths);

  @override
  List<Object> get props => [classList, selectedImages, selectedImagePaths];
}
//step 3
class TeacheractivityfeedSelectClassStudents extends TeacheractivityfeedState {}

class TeacheractivityfeedSelectClassStudentsError extends TeacheractivityfeedState {
  final String error;
  TeacheractivityfeedSelectClassStudentsError(this.error);
  @override
  List<Object> get props => [error];
}

class TeacheractivityfeedSelectClassStudentsLoaded extends TeacheractivityfeedState {
  final List<String> selectedImages;
  final List<String> selectedImagePaths;
  final List<dynamic> studentList;

  TeacheractivityfeedSelectClassStudentsLoaded(this.selectedImages, this.selectedImagePaths, this.studentList);

  @override
  List<Object> get props => [selectedImages, selectedImagePaths, studentList];
}

//deleting a feed
class TeacheractivityfeedDeleteFailed extends TeacheractivityfeedState {
  final String errorMsg;

  TeacheractivityfeedDeleteFailed(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class TeacheractivityfeedDeleteSuccessful extends TeacheractivityfeedState {}
