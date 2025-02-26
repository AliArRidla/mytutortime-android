part of 'teachermessagedetail_bloc.dart';

abstract class TeachermessagedetailState extends Equatable {
  const TeachermessagedetailState();
  
  @override
  List<Object> get props => [];
}

class TeachermessagedetailInitial extends TeachermessagedetailState {}

class TeachermessagedetailLoading extends TeachermessagedetailState {}

class TeachermessagedetailChatboxIdUpdated extends TeachermessagedetailState{
  final String chatboxId;
  TeachermessagedetailChatboxIdUpdated(this.chatboxId);

  @override
  List<Object> get props => [chatboxId];

}