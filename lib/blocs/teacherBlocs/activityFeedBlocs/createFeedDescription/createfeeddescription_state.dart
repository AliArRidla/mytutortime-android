part of 'createfeeddescription_bloc.dart';

abstract class CreatefeeddescriptionState extends Equatable {
  const CreatefeeddescriptionState();
  
  @override
  List<Object> get props => [];
}

class CreatefeeddescriptionInitial extends CreatefeeddescriptionState {}

class CreatefeeddescriptionTagsLoading extends CreatefeeddescriptionState {}


class CreatefeeddescriptionTagsLoaded extends CreatefeeddescriptionState{
  final List<dynamic> tagList;
  CreatefeeddescriptionTagsLoaded(this.tagList);
  @override
  List<Object> get props => [tagList];
}

class CreatefeeddescriptionTagsLoadingFailed extends CreatefeeddescriptionState{
  final String error;

  CreatefeeddescriptionTagsLoadingFailed(this.error);
  @override
  List<Object> get props => [error];
}

class CreatefeeddescriptionTagsUpdating extends CreatefeeddescriptionState{}

class CreatefeeddescriptionTagsUpdated extends CreatefeeddescriptionState{
  final List<String> selectedTagList;

  CreatefeeddescriptionTagsUpdated(this.selectedTagList);

  @override
  List<Object> get props => [selectedTagList];

}

class CreatefeeddescriptionPostFeedLoading extends CreatefeeddescriptionState{}

class CreatefeeddescriptionPostFeedfailed extends CreatefeeddescriptionState{
  final String errorMsg;

  CreatefeeddescriptionPostFeedfailed(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class CreatefeeddescriptionPostFeedSuccessful extends CreatefeeddescriptionState{}
