import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentAttendanceQr/parentattendanceqr_bloc.dart';
import 'package:mytutortime/blocs/parentAttendance/parentattendance_bloc.dart';
import 'package:mytutortime/blocs/parentAttendanceTemperature/parentattendancetemperature_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/attendance_scanqr.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:flutter/services.dart';

class AttendanceTemperaturePage extends StatefulWidget {
  final List<Child>? childList;
  final String? attendanceType;

  const AttendanceTemperaturePage(
      {this.childList, this.attendanceType, Key? key})
      : super(key: key);
  // const TeacherTemperature(
  //     {this.childList, this.guestClass, this.grade, this.isGuest,this.attendanceType, Key? key})
  //     : super(key: key);

  @override
  _AttendanceTemperaturePageState createState() =>
      _AttendanceTemperaturePageState();
}

class _AttendanceTemperaturePageState extends State<AttendanceTemperaturePage> {
  final _formKey = GlobalKey<FormState>();
  List<Child> children = [];
  String? attendanceType = '';
  bool allFieldsValid = false;
  List<dynamic> temperatureList = [];
  ParentRepository _parentRepository = ParentRepository();

  @override
  Widget build(BuildContext context) {


    // print(BlocProvider.of<ParentattendanceBloc>(context));
    // print(identityHashCode(BlocProvider.of<ParentattendanceBloc>(context)));

    children = widget.childList!;

    attendanceType = widget.attendanceType;

    temperatureList.length = children.length;


    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<ParentattendanceBloc>(context),
        ),
        BlocProvider(
           create: (context) =>
            ParentattendancetemperatureBloc()
        ),
      ],
      child: BlocListener<ParentattendancetemperatureBloc, ParentattendancetemperatureState>(
        listener: (context, state) {
          // TODO: implement listener
          // if (state is ParentattendanceStudentsLoadError){
          //   CustomSnackbarError.showErrorSnackbar(context, state.error);
          // }
          if(state is EnableButtonOptions){
            // print('button state is enabled!');
            allFieldsValid = true;
          }
          if(state is DisableButtonOptions){
            // print('button state is disabled!');
            allFieldsValid = false;
          }
        },
        child: BlocBuilder<ParentattendancetemperatureBloc, ParentattendancetemperatureState>(
          builder: (context, state) {
            // if (state is ParentattendanceStudentsLoading){
            //   return Center(
            //     child: Padding(
            //       padding: EdgeInsets.only(),
            //       child: CircularProgressIndicator(
            //         color: Color(0XFFEC1C24),
            //       ),
            //     ),
            //   );
            // }

            // if(state is ParentattendanceStudentsLoaded){
            return Scaffold(
                backgroundColor: Color(0XFFFFFFFF),
                appBar: AppBar(
                  centerTitle: true,
                  toolbarHeight: 0 * SizeConfig.heightMultiplier,
                  shadowColor: Color(0XFFEC1C24),
                  backgroundColor: Color(0XFFEC1C24),
                  leading: IconButton(
                      onPressed: () {},
                      icon: Icon(
                        Icons.chevron_left,
                        color: Colors.white,
                      )),
                ),
                resizeToAvoidBottomInset: false,
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerDocked,
                floatingActionButtonAnimator: null,
                floatingActionButton: allFieldsValid == true
                    ? Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        SizedBox(
                          height: 6 * SizeConfig.heightMultiplier,
                          width: 70 * SizeConfig.widthMultiplier,
                          child: ElevatedButton(
                              style: ButtonStyle(
                                  backgroundColor: MaterialStateProperty.all(
                                      Color(0XFF0071BB))),
                              onPressed: () {
                                // print(identityHashCode(BlocProvider.of<ParentattendanceBloc>(context)));

                                Navigator.of(context).push(
                              MaterialPageRoute<ParentattendanceBloc>(
                                  builder: (_) => MultiBlocProvider( 
                                      providers: [
                                          BlocProvider.value(
                                              value: BlocProvider.of<ParentattendanceBloc>(context),
                                          ),
                                          BlocProvider(
                                             create: (context) => ParentattendanceqrBloc(parentRepository: _parentRepository)
                                          ),
                                      ],
                                  child: AttendanceScanQrPage(
                                  childList: children,
                                  attendanceType: attendanceType,
                                  temperatureList: temperatureList,
                                  )
                                    )
                                  ));
                              },
                              // child: firstSelectionStatus == "in"
                              //     ? Text('actions.check_out'.tr())
                              //     : Text('actions.check_in'.tr())),
                              child: Text('parent_attendance_temperature_page.btn_scan_qr'.tr())),
                        ),
                        // SizedBox(
                        //   height: 2 * SizeConfig.heightMultiplier
                        // ),
                        // SizedBox(
                        //   height: 6 * SizeConfig.heightMultiplier,
                        //   width: 70 * SizeConfig.widthMultiplier,
                        //   child: ElevatedButton(
                        //       style: ButtonStyle(
                        //           backgroundColor: MaterialStateProperty.all(
                        //               Color(0XFF0071BB))),
                        //       onPressed: () {},
                        //       // child: firstSelectionStatus == "in"
                        //       //     ? Text('actions.check_out'.tr())
                        //       //     : Text('actions.check_in'.tr())),
                        //       child: Text('parent_attendance_temperature_page.btn_send_teacher'.tr())),
                        // ),
                        // SizedBox(
                        //   height: 2 * SizeConfig.heightMultiplier
                        // ),
                        // SizedBox(
                        //   height: 6 * SizeConfig.heightMultiplier,
                        //   width: 70 * SizeConfig.widthMultiplier,
                        //   child: ElevatedButton(
                        //       style: ButtonStyle(
                        //           backgroundColor: MaterialStateProperty.all(
                        //               Color(0XFF0071BB))),
                        //       onPressed: () {},
                        //       // child: firstSelectionStatus == "in"
                        //       //     ? Text('actions.check_out'.tr())
                        //       //     : Text('actions.check_in'.tr())),
                        //       child: Text('parent_attendance_temperature_page.btn_save_for_later'.tr())),
                        // ),
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier
                        ),
                      ],
                    )
                    : null,
                body: GestureDetector(
                  onTap: (){
                    // print('testing gesssture');
                    FocusScope.of(context).unfocus();
                  },
                  child: Column(children: [
                    Stack(children: [
                      Container(
                        child: ClipPath(
                          clipper: CustomShape(),
                          child: Container(
                            decoration: BoxDecoration(
                                image: DecorationImage(
                                    image: AssetImage(
                                        "assets/images/TopBackgroundRed.png"),
                                    fit: BoxFit.cover)),
                            width: double.infinity,
                            height: 30.0 * SizeConfig.heightMultiplier,
                            // color: Color(0XFFEC1C24),
                            child: Center(
                              child: Container(
                                width: 40.0 * SizeConfig.widthMultiplier,
                                child: Text(
                                  'parent_attendance_temperature_page.title'.tr(),
                                  // 'Testing',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Color(0XFFFFFFFF),
                                    fontSize: 2.5 * SizeConfig.textMultiplier,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Positioned(
                          top: 5,
                          left: 5,
                          child: Container(
                            alignment: Alignment.topLeft,
                            child: IconButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                icon: Icon(
                                  TutorTimeIcons.icons_arrow_left,
                                  color: Colors.white,
                                  size: 5 * SizeConfig.widthMultiplier,
                                )),
                          ))
                    ]),
                    state is ParentattendanceStudentsLoading
                        ? Center(
                            child: Padding(
                              padding: EdgeInsets.only(),
                              child: CircularProgressIndicator(
                                color: Color(0XFFEC1C24),
                              ),
                            ),
                          )
                        : Expanded(
                            // height: MediaQuery.of(context).size.height,
                            child: Container(
                              padding: EdgeInsets.only(
                                  left: 4 * SizeConfig.widthMultiplier,
                                  right: 4 * SizeConfig.widthMultiplier),
                              child: Form(
                                key: _formKey,
                                child: GridView.builder(
                                  shrinkWrap: true,
                                  physics: BouncingScrollPhysics(),
                                  itemCount: children.length,
                                  // itemCount: 15,
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 2,
                                  ),
                                  itemBuilder: (BuildContext context, int index) {
                                    return Stack(
                                        alignment: Alignment.center,
                                        children: [
                                          Container(
                                            // color: selectedChildren.contains(children[index].id) ? Colors.red : Colors.blue,
                                            child: GestureDetector(
                                              // onTap: firstSelectionStatus == "" || firstSelectionStatus == children[index].status ? (){
                
                                              //   // print('testing click event');
                                              //   HapticFeedback.lightImpact();
                                              //   if(selectedChildren.contains(children[index].id)){
                                              //     // print('removing child from the selection');
                                              //     BlocProvider.of<ParentattendanceBloc>(context)..add(UnSelectStudent (selectedChildren,children[index].id!,children[index].status!));
                                              //   }else{
                                              //     BlocProvider.of<ParentattendanceBloc>(context)..add(SelectStudent(selectedChildren,children[index].id!,children[index].status!));
                                              //   }
                
                                              // } : null,
                                              // onTap: selectedChildren.contains(children[index].id) ? (){
                                              //      BlocProvider.of<ParentattendanceBloc>(context)..add(UnSelectStudent (selectedChildren,children[index].id!,children[index].status!));
                
                                              // } : null,
                                              child: Container(
                                                // color: Colors.blue,
                                                // height: 14 * SizeConfig.heightMultiplier,
                                                width: 28 *
                                                    SizeConfig.widthMultiplier,
                                                // color: Colors.blue,
                                                child: Column(
                                                  children: [
                                                    Stack(
                                                      children: [
                                                        Container(
                                                          margin: EdgeInsets.only(
                                                              top: 1 *
                                                                  SizeConfig
                                                                      .widthMultiplier),
                                                          width: 26 *
                                                              SizeConfig
                                                                  .widthMultiplier,
                                                          height: 10 *
                                                              SizeConfig
                                                                  .heightMultiplier,
                                                          child: ClipPath(
                                                            clipper:
                                                                CustomImageClipper(),
                                                            // child: Image.network(
                                                            //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                                            // ),
                                                            child: children[index]
                                                                        .gender ==
                                                                    "m"
                                                                ? Image.asset(
                                                                    "assets/images/boy-avatar.png",
                                                                    fit: BoxFit
                                                                        .cover,
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                  )
                                                                : Image.asset(
                                                                    "assets/images/girl-avatar.png",
                                                                    fit: BoxFit
                                                                        .contain,
                                                                    alignment:
                                                                        Alignment
                                                                            .center,
                                                                  ),
                                                          ),
                                                        ),
                                                        // selectedChildren.contains(children[index].id) ? Positioned(
                                                        //     top: 0,
                                                        //     left: 4 * SizeConfig.widthMultiplier,
                                                        //     width: 20 * SizeConfig.widthMultiplier,
                                                        //     height: 11 * SizeConfig.heightMultiplier,
                                                        //     child: ClipPath(
                                                        //       clipper:
                                                        //           CustomImageClipper(),
                                                        //       // child: Image.network(
                                                        //       //   "https://images.unsplash.com/photo-1513775192371-1b9d33760c3f"
                                                        //       // ),
                                                        //       child: Container(
                                                        //           width: MediaQuery.of(context).size.width,
                                                        //           height: MediaQuery.of(context).size.height,
                                                        //           color: Color.fromRGBO(0, 0, 0, 0.5),
                                                        //           child: Center(child: Icon(Icons.check, size: 10 * SizeConfig.widthMultiplier,color: Colors.white,),),
                                                        //       ),
                                                        //      ),
                                                        //   ) : SizedBox(height: 0,),
                                                        Positioned(
                                                            top: 0,
                                                            right: 3 *
                                                                SizeConfig
                                                                    .widthMultiplier,
                                                            child: Container(
                                                              // color: Colors.white,
                                                              width: SizeConfig
                                                                      .widthMultiplier *
                                                                  4,
                                                              height: SizeConfig
                                                                      .heightMultiplier *
                                                                  4,
                                                              decoration: children[index]
                                                                          .status ==
                                                                      "in"
                                                                  ? BoxDecoration(
                                                                      color: Colors
                                                                          .green,
                                                                      shape: BoxShape
                                                                          .circle,
                                                                      border: Border.all(
                                                                          color: Colors
                                                                              .white,
                                                                          width:
                                                                              2.0))
                                                                  : BoxDecoration(
                                                                      color: Colors
                                                                          .red,
                                                                      shape: BoxShape
                                                                          .circle,
                                                                      border: Border.all(
                                                                          color: Colors
                                                                              .white,
                                                                          width:
                                                                              2.0)
                                                                      // borderRadius: BorderRadius.all(1.0)
                                                                      ),
                                                            )),
                                                      ],
                                                    ),
                                                    Container(
                                                        child: Text(
                                                      '${children[index].firstName!}',
                                                      style: CustomTextStyle
                                                          .boldSmallTitle(
                                                              context),
                                                      textAlign: TextAlign.center,
                                                    )),
                                                    Container(
                                                      width: 15 *
                                                          SizeConfig
                                                              .widthMultiplier,
                                                      height: 8 *
                                                          SizeConfig
                                                              .heightMultiplier,
                                                      child: TextFormField(
                                                        // cursorHeight: 20.0,
                                                        textAlign:
                                                            TextAlign.center,
                                                        enabled: true,
                                                        keyboardType:
                                                            TextInputType.numberWithOptions(decimal: true),
                                                        validator: (val) {
                                                          
                                                          if (val == null ||
                                                              val.isEmpty) {
                                                            return 'Invalid temperature';
                                                          }
                                                          if (double.parse(val) >=
                                                              38) {
                                                            return 'Above normal';
                                                          }
                                                          if (double.parse(val) <=
                                                              36) {
                                                            return 'Below normal';
                                                          }
                                                          return null;
                                                        },
                                                        onSaved: (val) {
                                                          temperatureList[index] = val;
                                                        },
                                                        // onChanged: (value) => {
                                                        //   // this.temperatureList[i] = value,
                                                        //   // BlocProvider.of<TeachercheckinBloc>(context).add(OnChangingTemperature(this.temperatureList))
                                                        // },
                                                        decoration:
                                                            new InputDecoration(
                                                          errorMaxLines: 3,
                                                          contentPadding: EdgeInsets.only(
                                                              top: 1.2 *
                                                                  SizeConfig
                                                                      .heightMultiplier,
                                                              left: 1.2 *
                                                                  SizeConfig
                                                                      .widthMultiplier,
                                                              bottom: 2.5 *
                                                                  SizeConfig
                                                                      .heightMultiplier),
                                                          errorStyle: TextStyle(
                                                              fontSize: 1.0 *
                                                                  SizeConfig
                                                                      .textMultiplier),
                                                          focusedBorder:
                                                              OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0XFFFFCA34),
                                                                width: 1.5),
                                                          ),
                                                          enabledBorder:
                                                              OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0XFFC1C1C1),
                                                                width: 1.0),
                                                          ),
                                                          errorBorder:
                                                              OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0XFFFF0000),
                                                                width: 1.0),
                                                          ),
                                                          focusedErrorBorder:
                                                              OutlineInputBorder(
                                                            borderSide: BorderSide(
                                                                color: Color(
                                                                    0XFFFF0000),
                                                                width: 1.0),
                                                          ),
                                                          // hintText: 'Email address',
                                                          // hintText: tr('email_address'),
                                                          // hintStyle: Theme.of(context).textTheme.caption
                                                          // hintStyle: CustomTextStyle.formPlaceholderText(context) ,
                                                          // suffixIcon: Icon(TutorTimeIcons.noun_thermometer_791644)
                                                        ),
                                                      ),
                                                    ),
                                                  ],
                                                ),
                                              ),
                                            ),
                                          ),
                
                                          // selectedChildren.length > 0 && firstSelectionStatus != children[index].status ?
                                          // Positioned(
                                          //   left: 13 * SizeConfig.widthMultiplier,
                                          //   top: 1 * SizeConfig.heightMultiplier,
                                          //   child: Container(
                                          //     color: Color.fromRGBO(255, 255, 255, 0.7),
                                          //     height: 12 * SizeConfig.heightMultiplier,
                                          //     width: 20 * SizeConfig.widthMultiplier,
                                          //   ),
                                          // ) :
                                          // SizedBox(height: 0,)
                                        ]);
                                  },
                                ),
                                onChanged: () {
                                  if (_formKey.currentState!.validate()) {
                                    // allFieldsValid = true;
                                    //enable the submit button
                                    _formKey.currentState!.save();
                                    // print('all fields are valid!!!!!');
                
                                    BlocProvider.of<ParentattendancetemperatureBloc>(context)
                                        .add(EnableOptionButtons());
                                  } else {
                                    // BlocProvider.of<TeachercheckinBloc>(context)
                                    //     .add(DisbaleEnterPinButton());
                                    // print('all fields are not valid');
                
                                    BlocProvider.of<ParentattendancetemperatureBloc>(context)
                                        .add(DisableOptionButtons());
                                  }
                                },
                              ),
                            ),
                          )
                  ]),
                ));
          },
        ),
      ),
    );
    // );
  }
}

class CustomShape extends CustomClipper<Path> {
  @override
  getClip(Size size) {
    double height = size.height;
    double width = size.width;
    var path = Path();
    path.lineTo(0, height - 50);
    path.quadraticBezierTo(width / 2, height, width, height - 50);
    path.lineTo(width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper oldClipper) {
    return true;
  }
}

class CustomImageClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(size.width * 0.1, size.height * 0.2);

    //first line
    path.cubicTo(size.width * 0.1, size.height * 0.2, size.width * 0.5,
        size.height * 0.1, size.width * 0.8, size.height * 0.2);

    //second line
    path.cubicTo(size.width * 0.8, size.height * 0.2, size.width * 0.9,
        size.height * 0.5, size.width * 0.8, size.height * 0.8);

    //third line
    path.cubicTo(size.width * 0.8, size.height * 0.8, size.width * 0.5,
        size.height * 0.9, size.width * 0.1, size.height * 0.8);

    path.cubicTo(size.width * 0.1, size.height * 0.8, size.width * 0.01,
        size.height * 0.5, size.width * 0.1, size.height * 0.20);

    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomImageClipper oldClipper) => false;
}
