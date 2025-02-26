part of 'parentattendancetemperature_bloc.dart';

abstract class ParentattendancetemperatureState extends Equatable {
  const ParentattendancetemperatureState();
  
  @override
  List<Object> get props => [];
}

class ParentattendancetemperatureInitial extends ParentattendancetemperatureState {}


class EnableButtonOptions extends ParentattendancetemperatureState {}

class DisableButtonOptions extends ParentattendancetemperatureState {}