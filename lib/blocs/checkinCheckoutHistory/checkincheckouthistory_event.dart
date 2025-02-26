part of 'checkincheckouthistory_bloc.dart';

abstract class CheckincheckouthistoryEvent extends Equatable {
  const CheckincheckouthistoryEvent();

  @override
  List<Object> get props => [];
}


class CheckincheckouthistoryInitialEvent extends CheckincheckouthistoryEvent{}


class CheckincheckouthistoryGetDetails extends CheckincheckouthistoryEvent{
  final int studentId;

  CheckincheckouthistoryGetDetails(this.studentId);

  @override
  List<Object> get props => [studentId];
}