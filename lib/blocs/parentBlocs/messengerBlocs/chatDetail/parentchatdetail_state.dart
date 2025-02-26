part of 'parentchatdetail_bloc.dart';

abstract class ParentmessagedetailState extends Equatable {
  const ParentmessagedetailState();
  
  @override
  List<Object> get props => [];
}

class ParentmessagedetailInitial extends ParentmessagedetailState {}
class ParentmessagedetailLoading extends ParentmessagedetailState {}

class ParentmessagedetailChatboxIdUpdated extends ParentmessagedetailState{
  final String chatboxId;
  ParentmessagedetailChatboxIdUpdated(this.chatboxId);

  @override
  List<Object> get props => [chatboxId];

}