part of 'teachercheckin_bloc.dart';

abstract class TeachercheckinEvent extends Equatable {
  const TeachercheckinEvent();

  @override
  List<Object> get props => [];
}


class InitialEvent extends TeachercheckinEvent{
  final List<dynamic> checkinList;
  final List<dynamic> temperatureList;
  InitialEvent(this.checkinList, this.temperatureList);

  @override
  List<Object> get props => [checkinList, temperatureList];
}

// class OnChangingTemperature extends TeachercheckinEvent{
//   final List<dynamic> temperatureList;

//   OnChangingTemperature(this.temperatureList);

//   @override
//   List<Object> get props => [temperatureList];
// }


class EnableEnterPinButton extends TeachercheckinEvent {}

class DisbaleEnterPinButton extends TeachercheckinEvent {}


class EnterPinCode extends TeachercheckinEvent{
  final List<int> passcode;
  // final int number;
  // EnterPinCode(this.passcode,this.number);
  EnterPinCode(this.passcode);

  @override 
  List<Object> get props => [passcode];
}


class proceedToPincode extends TeachercheckinEvent{}


// class SubmitTemperature extends TeachercheckinEvent {

// }

class PostAttendanceRecord extends TeachercheckinEvent{
  final List<dynamic> studentList;
  final List<dynamic> temperatureList;
  final int guestClass;
  final bool isGuest;
  // final String type;

  PostAttendanceRecord(this.studentList, this.temperatureList, this.guestClass, this.isGuest);

  @override 
  List<Object> get props => [studentList,temperatureList,guestClass, isGuest];

}