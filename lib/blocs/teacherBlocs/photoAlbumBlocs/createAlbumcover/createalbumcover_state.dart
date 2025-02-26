part of 'createalbumcover_bloc.dart';

abstract class CreatealbumcoverState extends Equatable {
  const CreatealbumcoverState();
  
  @override
  List<Object> get props => [];
}

class CreatealbumcoverInitial extends CreatealbumcoverState {}

class CreatealbumcoverUpdated extends CreatealbumcoverState{
  final List<int> selectedImageIndexList;

  CreatealbumcoverUpdated(this.selectedImageIndexList);

  @override
  List<Object> get props => [selectedImageIndexList];
}