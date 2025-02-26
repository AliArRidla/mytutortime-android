part of 'teachermessagedetail_bloc.dart';

abstract class TeachermessagedetailEvent extends Equatable {
  const TeachermessagedetailEvent();

  @override
  List<Object> get props => [];
}

class CreateChatImageReadyevent extends TeachermessagedetailEvent {
  final List<String> images;
  final List<String> imagePaths;

  CreateChatImageReadyevent(this.images, this.imagePaths);

  @override
  List<Object> get props => [images, imagePaths];
}

class TeachermessagedetailFirstMessageSent extends TeachermessagedetailEvent{
  final String chatboxId;
  TeachermessagedetailFirstMessageSent(this.chatboxId);

  @override
  List<Object> get props => [chatboxId];
} 