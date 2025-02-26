import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:mytutortime/models/event.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentcalendarlisting_event.dart';
part 'parentcalendarlisting_state.dart';

class ParentcalendarlistingBloc
    extends Bloc<ParentcalendarlistingEvent, ParentcalendarlistingState> {
  final ParentRepository _parentRepository;

  ParentcalendarlistingBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParentcalendarlistingInitial()) {
    // on<ParentcalendarlistingEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    // on<ParentcalendarlistingInitialEvent>((event, emit) => _loadCalendarData(emit, event.calendarStartDate, event.calendarLastDate, DateTime.now().toUtc()));
    on<ParentcalendarlistingInitialEvent>((event, emit) => _loadCalendarData(
        emit,
        event.calendarStartDate,
        event.calendarLastDate,
        event.focusDate));

    on<ParentcalendarlistingUpdateRange>((event, emit) => _loadCalendarData(
        emit,
        event.calendarStartDate,
        event.calendarLastDate,
        event.focusDate));

    on<ParentcalendarlistingDaySelectEvent>((event, emit) {
      emit(ParentcalendarlistingRefreshState());
      emit(ParentcalendarlistingDaySelectionUpdated(event.selectedDate));
    });
  }

  Future<void> _loadCalendarData(Emitter<ParentcalendarlistingState> emit,
      DateTime startDate, DateTime lastDate, DateTime focusDate) async {
    emit(ParentcalendarlistingLoading());

    await Future.delayed(Duration(seconds: 1));

    var response = await _parentRepository.getCalendarData(startDate, lastDate);

    int dayCount = lastDate.difference(startDate).inDays + 1;
    List<DateTime> listOfDates = List.generate(
        dayCount,
        (index) => DateTime.utc(
            startDate.year, startDate.month, startDate.day + index));
    if (response['status'] == "failed") {
      emit(ParentcalendarlistingError(response['message']));
    } else {
      List<dynamic> classesList = response['data']['class_list'].toList();
      List<dynamic> EventsList = response['data']['events'].toList();
      List<dynamic> HolidaysList = response['data']['holidays'].toList();
      Map<DateTime, List<Event>> allCalendarCurrentMonthevents = {};

      for (dynamic classItem in classesList) {
        if (classItem['start_date'] != null) {
          // print('before split date is ');
          // print(classItem['start_date']);
          List splitStartDate = classItem['start_date'].toString().split("/");
          DateTime classStartDate = DateTime.utc(int.parse(splitStartDate[2]),
              int.parse(splitStartDate[1]), int.parse(splitStartDate[0]));
          // print('after split date in utc is: ');
          // print(classStartDate);
          List daysInWeek =
              classItem['dow'] != null ? classItem['dow'].toList() : [];

          //enddate
          List splitEndDate = classItem['end_date'].toString().split("/");
          DateTime classEndDate = DateTime.utc(int.parse(splitEndDate[2]),
              int.parse(splitEndDate[1]), int.parse(splitEndDate[0]));

          //check if the current class starting date/endingdate falls within the current calendar dates
          bool classExists = false;
          if (classStartDate.isBefore(listOfDates[0]) ||
              classStartDate.isAtSameMomentAs(listOfDates[0])) {
            if (classEndDate.isAfter(listOfDates[0])) {
              // thedate.weekday
              // dateAndClassMap{}
              // print(
              //     'the class startdate is before the calendar start date and class enddaate is after the calendarstart date');
              classExists = true;
            }
          } else if (classStartDate.isAfter(listOfDates[0]) ||
              classStartDate.isBefore(listOfDates.last)) {
            // print('the class startdate is after the calendar start date');
            classExists = true;
          } else {
            // print('class date is not before the calendar start date');
            // print('class date is not the same as the calendar start date');
          }

          if (classExists == true) {
            for (DateTime thedate in listOfDates) {
              // print('for each date in the range :');
              // print(thedate);
              // print('the class date');
              // print(classStartDate);

              if (thedate.isAfter(classStartDate) ||
                  thedate.isAtSameMomentAs(classStartDate)) {
                // print('yess the thedate is after the classstart date!!!');
                if (thedate.isBefore(classEndDate) ||
                    thedate.isAtSameMomentAs(classEndDate)) {
                  bool eventExists = false;

                  if (thedate.weekday == 1 && daysInWeek.contains("monday")) {
                    eventExists = true;
                  } else if (thedate.weekday == 2 &&
                      daysInWeek.contains("tuesday")) {
                    eventExists = true;
                  } else if (thedate.weekday == 3 &&
                      daysInWeek.contains("wednesday")) {
                    eventExists = true;
                  } else if (thedate.weekday == 4 &&
                      daysInWeek.contains("thursday")) {
                    eventExists = true;
                  } else if (thedate.weekday == 5 &&
                      daysInWeek.contains("friday")) {
                    eventExists = true;
                  } else {
                    //sat & sunday
                  }

                  if (eventExists == true) {
                    String studentNames = '';
                    if (classItem
                        .containsKey('class_students_with_only_name')) {
                      List<dynamic> classStudents =
                          classItem['class_students_with_only_name'].toList();
                      for (dynamic classStudent in classStudents) {
                        if (studentNames != '') {
                          studentNames += ', ' + classStudent['first_name'];
                        } else {
                          studentNames += classStudent['first_name'];
                        }
                      }
                      if (classStudents.length > 0) {
                        // print(
                        //     'there are some students in this class that belongs to this parent ');
                        // print(classStudents);
                        // print('the final student names are ');
                        // print(studentNames);
                      }
                    }

                    if (allCalendarCurrentMonthevents.containsKey(thedate)) {
                      allCalendarCurrentMonthevents[thedate]!.add(Event(
                        titleTranslate: classItem['translations'],
                        title: classItem['class_name'],
                        type: 'class',
                        studentNames: studentNames,
                        startTime: classItem['class_starttime'],
                        endTime: classItem['class_endtime'],
                        date: thedate,
                        teacherName: classItem['primary_teacher_name'],
                        description: classItem['class_description'],
                        location: classItem['location'],
                      ));
                    } else {
                      //first item
                      allCalendarCurrentMonthevents[thedate] = [
                        Event(
                          titleTranslate: classItem['translations'],
                          title: classItem['class_name'],
                          type: 'class',
                          studentNames: studentNames,
                          startTime: classItem['class_starttime'],
                          endTime: classItem['class_endtime'],
                          date: thedate,
                          teacherName: classItem['primary_teacher_name'],
                          description: classItem['class_description'],
                          location: classItem['location'],
                        )
                      ];
                    }
                  }
                }
              }
              // }
            }
          }
        }
      }

      //loop events list
      for (dynamic eventItem in EventsList) {
        // print(eventItem);
        //loop through each date in the range
        List splitBookByDate = eventItem['book_by'].toString().split("/");
        DateTime eventBookByDate = DateTime.utc(int.parse(splitBookByDate[2]),
            int.parse(splitBookByDate[1]), int.parse(splitBookByDate[0]));

        List splitStartDate = eventItem['start_date'].toString().split("/");
        DateTime eventStartDate = DateTime.utc(int.parse(splitStartDate[2]),
            int.parse(splitStartDate[1]), int.parse(splitStartDate[0]));

        for (DateTime thedate in listOfDates) {
          if (thedate.isAtSameMomentAs(eventBookByDate)) {
            Event newEvent = Event(
                titleTranslate: eventItem['translations'],
                title: eventItem['title'],
                type: 'event',
                startTime: eventItem['start_time'],
                endTime: eventItem['end_time'],
                // date: thedate,
                bookByDate: thedate,
                lastDayToBook: true,
                teacherName: eventItem['incharge_name'],
                description: eventItem['description'],
                location: eventItem['location']);

            if (allCalendarCurrentMonthevents.containsKey(thedate)) {
              if (allCalendarCurrentMonthevents[thedate] != null) {
                allCalendarCurrentMonthevents[thedate]!.add(newEvent);
              } else {
                allCalendarCurrentMonthevents[thedate] = [newEvent];
              }
            } else {
              allCalendarCurrentMonthevents[thedate] = [newEvent];
            }
          }

          if (thedate.isAtSameMomentAs(eventStartDate)) {
            String bookByDateString = eventItem['book_by'];
            DateFormat format = DateFormat('dd/MM/yyyy');
            DateTime bookByDate = format.parse(bookByDateString);
            Event newEvent = Event(
                titleTranslate: eventItem['translations'],
                title: eventItem['title'],
                type: 'event',
                startTime: eventItem['start_time'],
                endTime: eventItem['end_time'],
                date: thedate,
                bookByDate: bookByDate,
                lastDayToBook: false,
                teacherName: eventItem['incharge_name'],
                description: eventItem['description'],
                location: eventItem['location']);

            if (allCalendarCurrentMonthevents.containsKey(thedate)) {
              if (allCalendarCurrentMonthevents[thedate] != null) {
                allCalendarCurrentMonthevents[thedate]!.add(newEvent);
              } else {
                allCalendarCurrentMonthevents[thedate] = [newEvent];
              }
            } else {
              allCalendarCurrentMonthevents[thedate] = [newEvent];
            }
          }
        }
      }

      //loop holidays list
      for (dynamic holidayItem in HolidaysList) {
        //loop through each date in the range
        List splitHolidayByDate =
            holidayItem['holiday_date'].toString().split("-");
        DateTime eventBookByDate = DateTime.utc(
            int.parse(splitHolidayByDate[0]),
            int.parse(splitHolidayByDate[1]),
            int.parse(splitHolidayByDate[2]));
        for (DateTime thedate in listOfDates) {
          if (thedate.isAtSameMomentAs(eventBookByDate)) {
            Event newEvent = Event(
              title: holidayItem['title'],
              type: 'holiday',
              startTime: holidayItem['start_time'],
              endTime: holidayItem['end_time'],
              date: thedate,
              // bookByDate: thedate,
              lastDayToBook: true,
              teacherName: holidayItem['incharge_name'],
              description: holidayItem['description'],
              location: holidayItem['location'],
              titleHoliday: holidayItem['title_holiday'],
              schoolId: holidayItem['school_id'],
              holidayDate: holidayItem['holiday_date'],
            );

            if (allCalendarCurrentMonthevents.containsKey(thedate)) {
              if (allCalendarCurrentMonthevents[thedate] != null) {
                allCalendarCurrentMonthevents[thedate]!.add(newEvent);
              } else {
                allCalendarCurrentMonthevents[thedate] = [newEvent];
              }
            } else {
              allCalendarCurrentMonthevents[thedate] = [newEvent];
            }
          }
        }
      }

      emit(ParentcalendarlistingLoaded(
          focusDate, classesList, allCalendarCurrentMonthevents));
    }
  }
}
