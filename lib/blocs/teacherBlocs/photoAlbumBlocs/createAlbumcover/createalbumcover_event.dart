part of 'createalbumcover_bloc.dart';

abstract class CreatealbumcoverEvent extends Equatable {
  const CreatealbumcoverEvent();

  @override
  List<Object> get props => [];
}


class CreatealbumcoverSelectionUpdated extends CreatealbumcoverEvent{
  final List<int> selectedImageIndexList;

  CreatealbumcoverSelectionUpdated(this.selectedImageIndexList);

  @override
  List<Object> get props => [selectedImageIndexList];
}