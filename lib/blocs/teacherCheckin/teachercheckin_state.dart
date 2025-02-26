part of 'teachercheckin_bloc.dart';

abstract class TeachercheckinState extends Equatable {
  const TeachercheckinState();
  
  @override
  List<Object> get props => [];
}

class TeachercheckinInitial extends TeachercheckinState {}

class TeachercheckinLoading extends TeachercheckinState{}


class CheckinListLoaded extends TeachercheckinState{
  final List<dynamic> checkinList;
  CheckinListLoaded(this.checkinList);

  @override 
  List<Object> get props => [checkinList];
}


class TemperatureinvalidError extends TeachercheckinState {
  final List<dynamic> checkinList;

  TemperatureinvalidError(this.checkinList);

  @override 
  List<Object> get props => [checkinList];

}


class EnableEnterPinButtonState extends TeachercheckinState {}
class DisableEnterPinButtonState extends TeachercheckinState {}

class ProceedToPinScreen extends TeachercheckinState{}

//to refresh the state
class PincodeProcessing extends TeachercheckinState{}

class PincodeEntered extends TeachercheckinState{
  final List<int> pincode;

  PincodeEntered(this.pincode);

  @override
  List<Object> get props => [pincode];
}

class PincodeValidating extends TeachercheckinState{}

class PincodeValidationError extends TeachercheckinState{
  final String error;

  PincodeValidationError(this.error);

  @override 
  List<Object> get props => [error];
}

class PincodeValidationSuccessful extends TeachercheckinState{}


class PincodePageError extends TeachercheckinState{
  final String errorMsg;

  PincodePageError(this.errorMsg);

  @override 
  List<Object> get props => [errorMsg];
}

class PostAttendanceRecordSuccessful extends TeachercheckinState {
  final int totalcheckedInStudents;

  PostAttendanceRecordSuccessful(this.totalcheckedInStudents);

  @override 
  List<Object> get props => [this.totalcheckedInStudents];
}

