part of 'checkincheckouthistory_bloc.dart';

abstract class CheckincheckouthistoryState extends Equatable {
  const CheckincheckouthistoryState();
  
  @override
  List<Object> get props => [];
}

class CheckincheckouthistoryInitial extends CheckincheckouthistoryState {}


class CheckincheckouthistoryLoading extends CheckincheckouthistoryState {}


class  CheckincheckouthistoryLoadError extends CheckincheckouthistoryState {
  final errorMsg;
  CheckincheckouthistoryLoadError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];

}


class CheckincheckouthistoryStudentLoaded extends CheckincheckouthistoryState{
  final List<Child> children;

  CheckincheckouthistoryStudentLoaded(this.children);

  @override
  List<Object> get props => [children];
}



//details page state below

class CheckincheckouthistoryDetailsLoaded extends CheckincheckouthistoryState{
  final List<dynamic> attendancesCheckinList;
  final List<dynamic> attendancesCheckoutList;

  CheckincheckouthistoryDetailsLoaded(this.attendancesCheckinList,this.attendancesCheckoutList);

  @override
  List<Object> get props => [attendancesCheckinList,attendancesCheckoutList];
}


class CheckincheckouthistoryDetailsLoading extends CheckincheckouthistoryState{}

class CheckincheckouthistoryDetailsLoadingError extends CheckincheckouthistoryState{
    final errorMsg;
    CheckincheckouthistoryDetailsLoadingError(this.errorMsg);

    @override
    List<Object> get props => [errorMsg];
}