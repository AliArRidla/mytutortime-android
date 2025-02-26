part of 'parentcalendarlisting_bloc.dart';

abstract class ParentcalendarlistingState extends Equatable {
  const ParentcalendarlistingState();

  @override
  List<Object> get props => [];
}

class ParentcalendarlistingInitial extends ParentcalendarlistingState {}

class ParentcalendarlistingError extends ParentcalendarlistingState {
  final String errorMsg;

  ParentcalendarlistingError(this.errorMsg);

  @override
  List<Object> get props => [errorMsg];
}

class ParentcalendarlistingLoaded extends ParentcalendarlistingState {
  final DateTime focusDate;
  final List<dynamic> classesData;
  final Map<DateTime, List<Event>> dateAndClassMap;

  ParentcalendarlistingLoaded(this.focusDate, this.classesData, this.dateAndClassMap);

  @override
  List<Object> get props => [focusDate ,classesData, dateAndClassMap];
}


class ParentcalendarlistingLoading extends ParentcalendarlistingState{}

class ParentcalendarlistingDaySelectionUpdated extends ParentcalendarlistingState{
  final DateTime selectedDate;

  ParentcalendarlistingDaySelectionUpdated(this.selectedDate);

   @override
  List<Object> get props => [selectedDate];

}

class ParentcalendarlistingRefreshState extends ParentcalendarlistingState{}