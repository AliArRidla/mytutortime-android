part of 'parentcalendarlisting_bloc.dart';

abstract class ParentcalendarlistingEvent extends Equatable {
  const ParentcalendarlistingEvent();

  @override
  List<Object> get props => [];
}

class InitialCalendar extends ParentcalendarlistingEvent{}

class ParentcalendarlistingInitialEvent extends ParentcalendarlistingEvent{
  final DateTime calendarStartDate;
  final DateTime calendarLastDate;
  final DateTime focusDate;

  ParentcalendarlistingInitialEvent(this.calendarStartDate, this.calendarLastDate, this.focusDate);

  @override
  List<Object> get props => [calendarStartDate, calendarLastDate, focusDate];
}


class ParentcalendarlistingUpdateRange extends ParentcalendarlistingEvent{
  final DateTime calendarStartDate;
  final DateTime calendarLastDate;
  final DateTime focusDate;
  ParentcalendarlistingUpdateRange(this.calendarStartDate,this.calendarLastDate,this.focusDate);

  @override
  List<Object> get props => [calendarStartDate, calendarLastDate, focusDate];

}

class ParentcalendarlistingDaySelectEvent extends ParentcalendarlistingEvent{
  final DateTime selectedDate;

  ParentcalendarlistingDaySelectEvent(this.selectedDate);

  @override
  List<Object> get props => [selectedDate];  
}