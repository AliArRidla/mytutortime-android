part of 'parentattendanceqr_bloc.dart';

abstract class ParentattendanceqrEvent extends Equatable {
  const ParentattendanceqrEvent();

  @override
  List<Object> get props => [];
}

class ParentattendanceqrEventInitial extends ParentattendanceqrEvent{}

class QrcodeScannedForCheckin extends ParentattendanceqrEvent{
  final String code;
  final List<Child> children;
  final List<dynamic> temperatureList;

  QrcodeScannedForCheckin(this.code, this.children, this.temperatureList);

  @override
  List<Object> get props => [code, children, temperatureList];
}

class ParentattendanceQrcodeRescan extends ParentattendanceqrEvent{}


class QrcodeScannedForCheckout extends ParentattendanceqrEvent{
  final String code;
  final List<Child> children;
  QrcodeScannedForCheckout(this.code,this.children);

  @override
  List<Object> get props => [code, children];
}
