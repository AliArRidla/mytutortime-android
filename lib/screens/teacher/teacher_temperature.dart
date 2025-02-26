import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendance/teacherattendance_bloc.dart';
import 'package:mytutortime/blocs/teacherAttendanceClass/teacherattendanceclass_bloc.dart';
import 'package:mytutortime/blocs/teacherCheckin/teachercheckin_bloc.dart';
import 'package:mytutortime/custom_button_styles.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/models/child.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/models/className.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/custom_image_clipper.dart';
import 'package:mytutortime/screens/teacher/teacher_pincode.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class TeacherTemperature extends StatefulWidget {
  final List<Child>? childList;
  final int? guestClass;
  final ClassName? grade;
  final bool? isGuest;
  final String? attendanceType;
  const TeacherTemperature({this.childList, this.guestClass, this.grade, this.isGuest, this.attendanceType, Key? key}) : super(key: key);

  @override
  _TeacherTemperatureState createState() => _TeacherTemperatureState();
}

class _TeacherTemperatureState extends State<TeacherTemperature> {
  TeacherRepository teacherRepository = TeacherRepository();

  bool allFieldsValid = false;

  List<dynamic> temperatureList = [];
  List<dynamic> studentList = [];
  List<dynamic> formValues = [];

  

  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    temperatureList.length = widget.childList!.length;

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => TeachercheckinBloc(teacherRepository: teacherRepository)..add(InitialEvent(widget.childList!, temperatureList)),
        ),
        BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context))
        // BlocProvider(
        //   create: (context) => TeacherattendanceclassBloc(teacherRepository: teacherRepository),
        // ),
      ],
      child: Scaffold(
        backgroundColor: Color(0XFFFFFFFF),
        appBar: AppBar(
          iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
          backgroundColor: Color(0XFFFFFFFF),
          elevation: 0,
          centerTitle: true,
          title: Text(
            'enter_temperature_page.enter_temp'.tr(),
            // 'Teacher attendance page',
            style: TextStyle(color: Color(0XFF303030), fontSize: 2.0 * SizeConfig.textMultiplier, fontWeight: FontWeight.bold),
          ),
        ),
        body: BlocListener<TeachercheckinBloc, TeachercheckinState>(
          listener: (context, state) {
            if (state is EnableEnterPinButtonState) {
              allFieldsValid = true;
            }
            if (state is DisableEnterPinButtonState) {
              allFieldsValid = false;
            }              
            if (state is CheckinListLoaded) {
              studentList = state.checkinList;
            }
          },
          child: BlocBuilder<TeachercheckinBloc, TeachercheckinState>(
            builder: (context, state) {
              if (state is TeachercheckinLoading) {
                customLoadingScreen();
              }
    // print('jumlah studentnya' + studentList.length.toString());
              return Container(
                child: Form(
                  key: _formKey,
                  child: Column(children: [
                    ListView.separated(
                      shrinkWrap: true,
                      itemCount: studentList.length,
                      itemBuilder: (context, i) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              //  flex: 1,
                              children: [
                                Container(
                                  // color: childrenSelectedList![i-1] == true
                                  //     ? Colors.blue
                                  //     : Colors.white,
                                  margin: EdgeInsets.all(1 * SizeConfig.widthMultiplier),
                                  width: 18 * SizeConfig.widthMultiplier,
                                  height: 10 * SizeConfig.heightMultiplier,
                                  child: ClipPath(
                                    clipper: CustomImageClipper(),
                                    // child: Image.network(
                                    //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                    // ),
                                    child: Image.asset(
                                      "assets/images/boy-avatar.png",
                                      fit: BoxFit.contain,
                                      alignment: Alignment.center,
                                    ),
                                  ),
                                )
                              ],
                            ),
                            Expanded(
                              flex: 3,
                              child: Container(
                                // height: 6.5 * SizeConfig.heightMultiplier,
                                margin: EdgeInsets.only(left: 5 * SizeConfig.widthMultiplier),
                                child: Text(
                                  '${studentList[i].firstName} ${studentList[i].lastName} ',
                                  style: CustomTextStyle.bodyTextLight(context),
                                  textAlign: TextAlign.start,
                                ),
                              ),
                            ),
                            Expanded(
                                flex: 1,
                                child: Align(
                                  alignment: Alignment.centerRight,
                                  child: Container(
                                    padding: EdgeInsets.all(2.0 * SizeConfig.widthMultiplier),
                                    height: 10 * SizeConfig.heightMultiplier,
                                    child: TextFormField(
                                      textAlign: TextAlign.center,
                                      enabled: true,
                                      keyboardType: TextInputType.numberWithOptions(decimal: true),
                                      validator: (val) {
                                        if (val == null || val.isEmpty) {
                                          return 'Invalid temperature';
                                        }
                                        if (double.parse(val) >= 38) {
                                          return 'Above normal';
                                        }
                                        if (double.parse(val) <= 36) {
                                          return 'Below normal';
                                        }
                                        return null;
                                      },
                                      onSaved: (val) {
                                        temperatureList[i] = val;
                                      },
                                      onChanged: (val) {
                                        // print('temperature of ${studentList[i]} is: ');
                                        // print(val.toString());
                                      },
                                      // onChanged: (value) => {
                                      //   // this.temperatureList[i] = value,
                                      //   // BlocProvider.of<TeachercheckinBloc>(context).add(OnChangingTemperature(this.temperatureList))
                                      // },
                                      decoration: new InputDecoration(
                                        errorMaxLines: 3,
                                        contentPadding: EdgeInsets.only(
                                            top: 1.2 * SizeConfig.heightMultiplier,
                                            left: 1.2 * SizeConfig.widthMultiplier,
                                            bottom: 2.5 * SizeConfig.heightMultiplier),
                                        errorStyle: TextStyle(fontSize: 1.0 * SizeConfig.textMultiplier),
                                        focusedBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Color(0XFFFFCA34), width: 1.5),
                                        ),
                                        enabledBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Color(0XFFC1C1C1), width: 1.0),
                                        ),
                                        errorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Color(0XFFFF0000), width: 1.0),
                                        ),
                                        focusedErrorBorder: OutlineInputBorder(
                                          borderSide: BorderSide(color: Color(0XFFFF0000), width: 1.0),
                                        ),
                                        // hintText: 'Email address',
                                        // hintText: tr('email_address'),
                                        // hintStyle: Theme.of(context).textTheme.caption
                                        // hintStyle: CustomTextStyle.formPlaceholderText(context) ,
                                        // suffixIcon: Icon(TutorTimeIcons.noun_thermometer_791644)
                                      ),
                                    ),
                                  ),
                                )),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 5 * SizeConfig.heightMultiplier,
                                  padding: EdgeInsets.only(right: 6 * SizeConfig.widthMultiplier),
                                  child: Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        '°C',
                                        textAlign: TextAlign.start,
                                        style: CustomTextStyle.silentText(context),
                                      )),
                                )
                              ],
                            )
                          ],
                        );
                        // );
                      },
                      separatorBuilder: (BuildContext context, int index) {
                        return Container(
                          width: MediaQuery.of(context).size.width,
                          decoration: BoxDecoration(border: Border(top: BorderSide(width: 1.0, color: Color(0XFFE8E8E8)))),
                        );
                      },
                    ),
                    Expanded(
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                            margin: EdgeInsets.only(bottom: 3 * SizeConfig.heightMultiplier),
                            // child: ElevatedButton(
                            //   child: Text('Enter pin to check-in'),
                            // onPressed: () {}
                            // ),
                            child: ElevatedButton(
                                // disabledColor: Color(0XFFA6CEE7),
                                style: ButtonStyle(
                                    backgroundColor:
                                        allFieldsValid ? WidgetStateProperty.all(Color(0XFF0071BB)) : WidgetStateProperty.all(Color(0XFFA6CEE7)),
                                    shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                                      RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(3.0),
                                        // side: BorderSide(color: Colors.red)
                                      ),
                                    )),
                                // onPressed: !_isButtonDisabled ? () => _saveForm() : null,
                                onPressed: allFieldsValid
                                    ? () => {
                                          print('button enabled'),
                                          // show passcode screen
                                          // BlocProvider.of<TeachercheckinBloc>(context).add(proceedToPincode())
                                          // Navigator.of(context).push(
                                          //   MaterialPageRoute<UserTokensPage>(
                                          //     builder: (_) => BlocProvider.value(
                                          //       value: BlocProvider.of<UserBloc>(context),
                                          //       child: UserTokensPage(),
                                          //     ),
                                          //   ),
                                          // );

                                          //            Navigator.of(context).push(
                                          // MaterialPageRoute<TeacherTemperature>(builder: (_) => BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context), child: TeacherTemperature(childList: [state.studentList[i]],guestClass: widget.classId,grade: widget.grade)))
                                          // );

                                          // Navigator.of(context).push(
                                          //     MaterialPageRoute<TeacherPincode>(
                                          //         builder: (_) => BlocProvider.value(
                                          //             value: BlocProvider.of<
                                          //                     TeachercheckinBloc>(
                                          //                 context),
                                          //             child: TeacherPincode(
                                          //                 temperatureList:
                                          //                     temperatureList,
                                          //                 studentList:
                                          //                     studentList,
                                          //                 guestClassId:
                                          //                     widget.guestClass,
                                          //                 grade:
                                          //                     widget.grade)))),

                                          Navigator.of(context).push(MaterialPageRoute<TeacherPincode>(
                                              builder: (_) => MultiBlocProvider(
                                                      providers: [
                                                        BlocProvider.value(value: BlocProvider.of<TeachercheckinBloc>(context)),
                                                        BlocProvider.value(value: BlocProvider.of<TeacherattendanceclassBloc>(context))
                                                      ],
                                                      child: TeacherPincode(
                                                        temperatureList: temperatureList,
                                                        studentList: studentList,
                                                        guestClassId: widget.guestClass,
                                                        grade: widget.grade,
                                                        isGuest: widget.isGuest,
                                                        type: widget.attendanceType,
                                                      )))),

                                          // Navigator.push(context,
                                          //   MaterialPageRoute(
                                          //     builder: (context){
                                          //         return BlocProvider.value(value: BlocProvider.of<TeachercheckinBloc>(context),child:TeacherPincode());
                                          //     }
                                          //   )
                                          // ),
                                        }
                                    : null,
                                child: Text(
                                  'enter_temperature_page.enter_pin_to_checkin'.tr(),
                                  // style: TextStyle(color: Color(0XFFFFFFFF)),
                                  style: CustomTextStyle.buttonText(context),
                                ).tr())),
                      ),
                    ),
                  ]),
                  onChanged: () {
                    print(_formKey.currentState!);
                    if (_formKey.currentState!.validate()) {
                      // allFieldsValid = true;
                      //enable the submit button
                      _formKey.currentState!.save();

                      BlocProvider.of<TeachercheckinBloc>(context).add(EnableEnterPinButton());
                    } else {
                      BlocProvider.of<TeachercheckinBloc>(context).add(DisbaleEnterPinButton());
                    }
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
