part of 'parentchatdetail_bloc.dart';

abstract class ParentmessagedetailEvent extends Equatable {
  const ParentmessagedetailEvent();

  @override
  List<Object> get props => [];
}


class ParentmessagedetailFirstMessageSent extends ParentmessagedetailEvent{
  final String chatboxId;
  ParentmessagedetailFirstMessageSent(this.chatboxId);

  @override
  List<Object> get props => [chatboxId];
} 