part of 'parentattendancetemperature_bloc.dart';

abstract class ParentattendancetemperatureEvent extends Equatable {
  const ParentattendancetemperatureEvent();

  @override
  List<Object> get props => [];
}


class EnableOptionButtons extends ParentattendancetemperatureEvent {}

class DisableOptionButtons extends ParentattendancetemperatureEvent {}