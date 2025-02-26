part of 'teachercreatenoticeform_bloc.dart';

abstract class TeachercreatenoticeformState extends Equatable {
  const TeachercreatenoticeformState();
  
  @override
  List<Object> get props => [];
}

class TeachercreatenoticeformInitial extends TeachercreatenoticeformState {}

class TeachercreatenoticeformFieldsUpdated extends TeachercreatenoticeformState{
  final String title;
  final String description;

  TeachercreatenoticeformFieldsUpdated(this.title, this.description);
  
  @override
  List<Object> get props => [title,description];

}

class TeachercreatenoticeformRefreshState extends TeachercreatenoticeformState {}

class TeachercreatenoticeformImageListUpdated extends TeachercreatenoticeformState {
  final List<String> imageList;

  TeachercreatenoticeformImageListUpdated(this.imageList);

  @override
  List<Object> get props => [imageList];

}


class TeachercreatenoticeformFileUpdated extends TeachercreatenoticeformState{
  final Map<dynamic,dynamic> file;

  TeachercreatenoticeformFileUpdated(this.file);

  @override
  List<Object> get props => [file];

}
// class TeachercreatenoticeformtitleUpdated extends 


class TeachercreatenoticeformSubmissionLoading extends TeachercreatenoticeformState{}

class TeachercreatenoticeformSubmissionError extends TeachercreatenoticeformState{
  final String errorMsg;

  TeachercreatenoticeformSubmissionError(this.errorMsg);

   @override
  List<Object> get props => [errorMsg];

}

class TeachercreatenoticeformSubmissionSuccessful extends TeachercreatenoticeformState{}