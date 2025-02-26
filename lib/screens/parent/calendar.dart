import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/calendarBlocs/calendarListing/parentcalendarlisting_bloc.dart';
import 'package:mytutortime/blocs/preferences/preferences_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/models/event.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/calendar_detail.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:table_calendar/table_calendar.dart';
import 'package:timeago/timeago.dart';

class CalendarPage extends StatefulWidget {
  @override
  _CalendarPageState createState() => _CalendarPageState();
}

class _CalendarPageState extends State<CalendarPage> {
  ParentRepository _parentRepository = ParentRepository();

  DateTime now = DateTime.now();

  late DateTime initialFirstDateOfMonth;
  late DateTime initialLastDateOfMonth;

  late DateTime currentSelectedDate =
      DateTime.utc(now.year, now.month, now.day);
  late DateTime currentFocusDate = DateTime.utc(now.year, now.month, now.day);

  String initialLastDate = '';
  List<dynamic> classList = [];

  late Map<DateTime, List<dynamic>> _events;

  Map<DateTime, List<Event>> _allCalendarCurrentMonthevents = {
    DateTime.utc(2021, 12, 22): [
      Event(title: 'Meeting URUS', type: 'class'),
      Event(title: 'Testing Danai Mobile', type: 'class')
    ],
    DateTime.utc(2021, 12, 25): [Event(title: 'Weekly Testing', type: 'event')],
    DateTime.utc(2021, 12, 4): [
      Event(title: 'Weekly Testing', type: 'reminder')
    ],
    DateTime.utc(2021, 6, 11): [Event(title: 'Weekly Testing', type: 'class')],
    DateTime.utc(2021, 6, 18): [Event(title: 'Weekly Testing', type: 'class')],
  };

  List<Event> _calendarEventsLoader(DateTime day) {
    return _allCalendarCurrentMonthevents[day] ?? [];
  }

  List<dynamic> _listOfDayEvents(DateTime dateTime) {
    return this._allCalendarCurrentMonthevents[dateTime] ?? [];
  }

  void _onDaySelected(DateTime date) {
    // print('day is pressed!');
    // print(date);
  }

  @override
  Widget build(BuildContext context) {
    String kode = context.locale.toString();
    setState(() {
      if (context.locale != null) {
        if (kode == 'en_US') {
          kode = 'en';
        } else if (kode == 'zh_Hant') {
          kode = 'tc';
        } else {
          kode = 'sc';
        }
      } else {
        kode = 'sc';
      }
    });
    var classTranslate = ' ';
    var eventTranslate = ' ';
    var negara;

    initialFirstDateOfMonth = DateTime.utc(now.year, now.month, 1);
    // initialLastDateOfMonth = DateTime(now.year, now.month + 1, 0).toUtc();
    initialLastDateOfMonth = DateTime.utc(now.year, now.month + 1, 0);

    // print('the first and last date :');
    // print(initialFirstDateOfMonth);
    // print(initialLastDateOfMonth);
    var title;

    // print('final all _allCalendarCurrentMonthevents');
    // print(_allCalendarCurrentMonthevents);

    return BlocProvider(
      create: (context) => ParentcalendarlistingBloc(
          parentRepository: _parentRepository)
        ..add(ParentcalendarlistingInitialEvent(
            initialFirstDateOfMonth, initialLastDateOfMonth, currentFocusDate)),
      child:
          BlocListener<ParentcalendarlistingBloc, ParentcalendarlistingState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is ParentcalendarlistingLoaded) {
            // print('state is updated ParentcalendarlistingLoaded');
            // print(state.dateAndClassMap);
            this.currentFocusDate = state.focusDate;
            this.classList = state.classesData;
            this._allCalendarCurrentMonthevents = state.dateAndClassMap;
            this.currentSelectedDate = state.focusDate;

            BlocProvider.of<ParentcalendarlistingBloc>(context)
              ..add(ParentcalendarlistingDaySelectEvent(
                  this.currentSelectedDate));
          }

          if (state is ParentcalendarlistingDaySelectionUpdated) {
            // print('selected date is updated');
            // print(state.selectedDate);
            this.currentSelectedDate = state.selectedDate;
          }
          // print('current stateeee is : ');
          // print(state);
        },
        child:
            BlocBuilder<ParentcalendarlistingBloc, ParentcalendarlistingState>(
          builder: (context, state) {
            return BlocConsumer<PreferencesBloc, PreferencesState>(
              listener: (context, state) {
                // TODO: implement listener
                // print("from calendar " + context.locale.toString());
              },
              builder: (context, state) {
                negara = context.locale.languageCode;
                EasyLocalization.of(context)!.setLocale(Locale(
                    context.locale.languageCode, context.locale.countryCode));
                return Scaffold(
                  backgroundColor: Color(0XFFFFFFFF),
                  appBar: AppBar(
                    backgroundColor: Color(0XFFFFFFFF),
                    elevation: 0,
                    centerTitle: true,
                    leading: IconButton(
                      icon: Icon(
                        Icons.arrow_back,
                        color: Colors
                            .transparent, // Mengatur warna ikon menjadi transparan
                      ),
                      onPressed: () {
                        // Logika ketika tombol leading ditekan
                        Navigator.pop(context);
                      },
                    ),
                    title: Text(
                      'parent_calendar_page.title'.tr(),
                      style: CustomTextStyle.appBarTitleBlack(context),
                    ),
                  ),
                  body: BlocBuilder<ParentcalendarlistingBloc,
                      ParentcalendarlistingState>(
                    builder: (context, state) {
                      return RefreshIndicator(
                        onRefresh: () async {
                          // print('refreshing ....');
                          return null;
                        },
                        child: Column(children: [
                          TableCalendar(
                            eventLoader: _calendarEventsLoader,
                            focusedDay: this.currentFocusDate,
                            firstDay: DateTime.utc(2024, 01, 01),
                            lastDay: DateTime.utc(2025, 12, 31),
                            headerStyle: HeaderStyle(
                                titleCentered: true,
                                titleTextStyle:
                                    CustomTextStyle.bodyTextLight(context)),
                            availableCalendarFormats: const {
                              CalendarFormat.month: 'Month'
                            },

                            calendarFormat: CalendarFormat.month,
                            rangeSelectionMode: RangeSelectionMode.disabled,
                            // rangeStartDay: DateTime(now.year, now.month - 1, 0),
                            daysOfWeekVisible: true,
                            daysOfWeekStyle: DaysOfWeekStyle(
                                dowTextFormatter: (date, locale) =>
                                    DateFormat.E(locale)
                                        .format(date)[0]
                                        .toUpperCase(),
                                weekdayStyle:
                                    CustomTextStyle.silentTextDateMultiline(
                                        context)),
                            calendarStyle: CalendarStyle(
                              selectedTextStyle:
                                  TextStyle(color: Colors.yellow),
                              outsideDaysVisible: false,
                              // defaultTextStyle: CustomTextStyle.bodyTextLight(context),
                              defaultDecoration: BoxDecoration(
                                color: Color(0XFFEC1C24),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              todayDecoration: BoxDecoration(
                                color: Color(0XFFEC1C24),
                                borderRadius: BorderRadius.circular(10.0),
                              ),
                              // selectedDecoration: BoxDecoration(color: Color(0XFFEC1C24), borderRadius: BorderRadius.circular(10.0),),
                            ),
                            onFormatChanged: null,
                            onDaySelected: (selectedDay, focusedDay) {
                              // _onDaySelected(selectedDay)

                              BlocProvider.of<ParentcalendarlistingBloc>(
                                  context)
                                ..add(ParentcalendarlistingDaySelectEvent(
                                    selectedDay));
                            },
                            onPageChanged: (focusedDay) {
                              // print('page is changed and the focus day is: ');
                              // print(focusedDay);
                              this.currentFocusDate = focusedDay;
                              // initialLastDateOfMonth = DateTime.utc(now.year, now.month + 1, 0);
                              DateTime newLastdate = DateTime.utc(
                                  focusedDay.year, focusedDay.month + 1, 0);
                              // print('the new last day is: ');
                              // print(newLastdate);
                              BlocProvider.of<ParentcalendarlistingBloc>(
                                  context)
                                ..add(ParentcalendarlistingUpdateRange(
                                    focusedDay, newLastdate, focusedDay));
                            },
                            calendarBuilders: CalendarBuilders(
                                // singleMarkerBuilder: (context, day, _allCalendarCurrentMonthevents) {
                                //       return Container(
                                //         decoration: BoxDecoration(
                                //           shape: BoxShape.circle,
                                //           color: Colors.black), //Change color
                                //           width: 5.0,
                                //           height: 5.0,
                                //           margin: const EdgeInsets.symmetric(horizontal: 1.5),
                                //       );
                                // },
                                // selectedBuilder: (ctx , date, dt){
                                //   print('testing selected builder');
                                //   return Text('T');
                                // },
                                defaultBuilder: (context, day, focusedDay) {
                              // return Text(day.day.toString());
                              // final text = DateFormat.E().format(day.day);

                              if (currentSelectedDate != null &&
                                  currentSelectedDate == day) {
                                return Center(
                                  child: Container(
                                    width: 10 * SizeConfig.widthMultiplier,
                                    height: 10 * SizeConfig.widthMultiplier,
                                    decoration: BoxDecoration(
                                      color: Color(0XFFFCE8E8),
                                      borderRadius: BorderRadius.circular(10.0),
                                    ),
                                    child: Center(
                                      child: Text(
                                        day.day.toString(),
                                        textAlign: TextAlign.center,
                                        style: TextStyle(color: Colors.black),
                                      ),
                                    ),
                                  ),
                                );
                              } else {
                                return Center(
                                  child: Text(
                                    day.day.toString(),
                                    style: TextStyle(color: Colors.black),
                                  ),
                                );
                              }
                            }, markerBuilder:
                                    (context, date, List<Event> events) {
                              // print('marker builderrrrrr');
                              // print(date);
                              // print(events);

                              Color color = Colors.blue;

                              // if(date.day == )

                              if (events.length > 0) {
                                // print('this date has some events;');
                                // print(events.length);
                                // print(date);

                                // for(Event event in events){

                                // }

                                for (var i = 0; i < events.length; i++) {
                                  // print(events[i]['type']!);
                                  if (events[i] != null) {
                                    // print('this is the eventttttt type');
                                    // print(events[i].type);
                                    if (events[i].type == "class") {
                                      color = Colors.pink;
                                    } else if (events[i].type == "event") {
                                      color = Colors.yellow;
                                    } else {
                                      color = Colors.green;
                                    }
                                  }
                                }

                                return Container(
                                  decoration: BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: color), //Change color
                                  width: 5.0,
                                  height: 5.0,
                                  margin: const EdgeInsets.symmetric(
                                      horizontal: 1.5),
                                );
                              }
                            }),
                          ),
                          state is ParentcalendarlistingLoading
                              ? Container(
                                  margin: EdgeInsets.only(
                                      top: 4 * SizeConfig.heightMultiplier),
                                  child: customLoadingScreen())
                              : Expanded(
                                  child: _allCalendarCurrentMonthevents[
                                                  currentSelectedDate] !=
                                              null &&
                                          _allCalendarCurrentMonthevents[
                                                      currentSelectedDate]!
                                                  .length >
                                              0
                                      ? ListView.builder(
                                          padding: EdgeInsets.all(8.0),
                                          itemCount: _allCalendarCurrentMonthevents[
                                                      currentSelectedDate] !=
                                                  null
                                              ? _allCalendarCurrentMonthevents[
                                                      currentSelectedDate]!
                                                  .length
                                              : 0,
                                          itemBuilder: (ctx, i) {
                                            if (_allCalendarCurrentMonthevents
                                                .containsKey(
                                                    currentSelectedDate)) {
                                              _allCalendarCurrentMonthevents[
                                                      currentSelectedDate]!
                                                  .forEach((element) {
                                                // print('printing each event--');
                                                // print(element.toMap());
                                              });
                                              Color borderColor =
                                                  Color(0XFFD69FD1);
                                              String subtitle = '';

                                              if (_allCalendarCurrentMonthevents[
                                                              currentSelectedDate]![
                                                          i]
                                                      .type ==
                                                  "class") {
                                                borderColor = Color(0XFFD69FD1);
                                                // print(_allCalendarCurrentMonthevents[
                                                //         currentSelectedDate]![i]
                                                //     .type);
                                                subtitle =
                                                    _allCalendarCurrentMonthevents[
                                                            currentSelectedDate]![i]
                                                        .studentNames!;
                                                // classTranslate =
                                                // _allCalendarCurrentMonthevents[
                                                //                 currentSelectedDate]
                                                //             ?[i]
                                                //         ?.titleTranslate[
                                                //     0]['class_name'];

                                                for (var k = 0; k < 3; k++) {
                                                  // print( _allCalendarCurrentMonthevents[
                                                  //                       currentSelectedDate]
                                                  //                   ?[i]
                                                  //               ?.titleTranslate[
                                                  //           k]['class_name']);
                                                  if (_allCalendarCurrentMonthevents[
                                                                      currentSelectedDate]
                                                                  ?[i]
                                                              ?.titleTranslate?[
                                                          k]['locale'] ==
                                                      kode) {
                                                    // print(context.locale);
                                                    // print("benar");
                                                    classTranslate =
                                                        _allCalendarCurrentMonthevents[
                                                                        currentSelectedDate]
                                                                    ?[i]
                                                                ?.titleTranslate[
                                                            k]['class_name'];
                                                  }
                                                  //  else {
                                                  //   classTranslate = "";
                                                  // }
                                                }
                                                // print(classTranslate);
                                                // print("calendar " +
                                                //     classTranslate!);
                                              } else if (_allCalendarCurrentMonthevents[
                                                          currentSelectedDate]![i]
                                                      .type ==
                                                  "event") {
                                                // print(_allCalendarCurrentMonthevents[
                                                //           currentSelectedDate]![0].type);
                                                // print(_allCalendarCurrentMonthevents[
                                                //         currentSelectedDate]?[i]
                                                //     ?.titleTranslate);
                                                for (var k = 0; k < 3; k++) {
                                                  if (_allCalendarCurrentMonthevents[
                                                              currentSelectedDate]?[i]
                                                          ?.titleTranslate !=
                                                      []) {
                                                    if (_allCalendarCurrentMonthevents[
                                                                        currentSelectedDate]
                                                                    ?[i]
                                                                ?.titleTranslate?[
                                                            k]['locale'] ==
                                                        kode) {
                                                      eventTranslate =
                                                          _allCalendarCurrentMonthevents[
                                                                          currentSelectedDate]
                                                                      ?[i]
                                                                  ?.titleTranslate[
                                                              k]['title'];
                                                    }
                                                  }
                                                }

                                                //  eventTranslate =
                                                //     _allCalendarCurrentMonthevents[
                                                //                     currentSelectedDate]
                                                //                 ?[i]
                                                //             ?.titleTranslate[
                                                //         0]['title'];
                                                borderColor = Colors.yellow;
                                                if (_allCalendarCurrentMonthevents[
                                                            currentSelectedDate]![i]
                                                        .lastDayToBook ==
                                                    true) {
                                                  subtitle =
                                                      'parent_calendar_page.last_day_to_book'
                                                          .tr()
                                                          .toString();
                                                }
                                              } else {
                                                borderColor = Colors.green;
                                              }
                                              return GestureDetector(
                                                child: Container(
                                                    margin: EdgeInsets.all(6.0),
                                                    padding: EdgeInsets.only(
                                                        top: 8.0,
                                                        bottom: 8.0,
                                                        left: 8.0,
                                                        right: 8.0),
                                                    width: double.infinity,
                                                    constraints: BoxConstraints(
                                                        minHeight: 10 *
                                                            SizeConfig
                                                                .heightMultiplier),
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.only(
                                                        topRight:
                                                            Radius.circular(8),
                                                        topLeft:
                                                            Radius.circular(8),
                                                        bottomRight:
                                                            Radius.circular(8),
                                                        bottomLeft:
                                                            Radius.circular(8),
                                                      ),
                                                      border: Border.all(
                                                          width: 2,
                                                          color: borderColor),
                                                    ),
                                                    child: Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .center,
                                                      children: [
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Text(
                                                                (_allCalendarCurrentMonthevents[currentSelectedDate]?[i]?.type == 'holiday')
                                                                    ? (_allCalendarCurrentMonthevents[currentSelectedDate]?[i]
                                                                            ?.titleHoliday ??
                                                                        'blank')
                                                                    : (_allCalendarCurrentMonthevents[currentSelectedDate]?[i]?.type ==
                                                                            'class'
                                                                        ? classTranslate
                                                                        : (_allCalendarCurrentMonthevents[currentSelectedDate]?[i]?.type ==
                                                                                'event'
                                                                            ? eventTranslate
                                                                            : 'blank2')),
                                                                style: CustomTextStyle
                                                                    .boldLittleTitle(
                                                                        context),
                                                              ),
                                                              SizedBox(
                                                                height: 1 *
                                                                    SizeConfig
                                                                        .heightMultiplier,
                                                              ),
                                                              (subtitle ==
                                                                          null ||
                                                                      subtitle
                                                                          .isEmpty)
                                                                  ? SizedBox()
                                                                  : Text(
                                                                      subtitle,
                                                                      style: CustomTextStyle
                                                                          .silentText(
                                                                              context))
                                                            ],
                                                          ),
                                                        ),
                                                        Expanded(
                                                          child: Column(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .center,
                                                            children: [
                                                              (_allCalendarCurrentMonthevents[currentSelectedDate]![
                                                                              i]
                                                                          .type ==
                                                                      'holiday')
                                                                  ? Text(
                                                                      '',
                                                                      style: CustomTextStyle
                                                                          .silentText(
                                                                              context),
                                                                    )
                                                                  : Text(
                                                                      '${_allCalendarCurrentMonthevents[currentSelectedDate]![i].startTime} - ${_allCalendarCurrentMonthevents[currentSelectedDate]![i].endTime}',
                                                                      style: CustomTextStyle
                                                                          .silentText(
                                                                              context),
                                                                    ),
                                                            ],
                                                          ),
                                                        )
                                                      ],
                                                    )),
                                                onTap: () {
                                                  if (_allCalendarCurrentMonthevents[
                                                              currentSelectedDate]![i]
                                                          .titleHoliday !=
                                                      null) {
                                                    // print("oke got it");
                                                  } else {
                                                    Navigator.push(
                                                      context,
                                                      MaterialPageRoute(
                                                        builder: (context) =>
                                                            CalendarDetail(
                                                                calendarEvent:
                                                                    _allCalendarCurrentMonthevents[
                                                                        currentSelectedDate]![i]),
                                                      ),
                                                    );
                                                  }
                                                },
                                              );
                                            } else {
                                              return SizedBox();
                                            }
                                          })
                                      : Column(
                                          children: [
                                            SizedBox(
                                              height: 4 *
                                                  SizeConfig.heightMultiplier,
                                            ),
                                            Container(
                                                margin: EdgeInsets.only(
                                                    bottom: 2 *
                                                        SizeConfig
                                                            .heightMultiplier),
                                                width: 32 *
                                                    SizeConfig.widthMultiplier,
                                                child: Image.asset(
                                                  'assets/images/no-tasks.png',
                                                  fit: BoxFit.cover,
                                                )),
                                            Text(
                                              'parent_calendar_page.no_tasks_today'
                                                  .tr(),
                                              style: CustomTextStyle
                                                  .silentTextMedium(context),
                                            )
                                          ],
                                        ))
                        ]),
                      );
                    },
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}
