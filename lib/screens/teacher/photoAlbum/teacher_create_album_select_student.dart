// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/albumListing/albumlisting_bloc.dart';
// import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/createAlbumSelectClass/createalbumselectclass_bloc.dart';
// import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/createAlbumSelectStudent/createalbumselectstudent_bloc.dart';
// import 'package:mytutortime/custom_loading_widget.dart';
// import 'package:mytutortime/custom_text_styles.dart';
// import 'package:easy_localization/easy_localization.dart';
// import 'package:mytutortime/repositories/teacher_repository.dart';
// import 'package:mytutortime/screens/widgets/snackbar_error.dart';
// import 'package:mytutortime/size_config.dart';

// class TeacherCreateAlbumSelectStudent extends StatefulWidget {
//   final String? albumTitle;
//   final List<int>? selectedClassList;
//   final List<String>? finalImageBase64List;
//   final List<String>? finalImagePathList;
//   final int? coverImageIndex;
//   const TeacherCreateAlbumSelectStudent(
//       {this.albumTitle,
//       this.selectedClassList,
//       this.finalImageBase64List,
//       this.finalImagePathList,
//       this.coverImageIndex,
//       Key? key})
//       : super(key: key);

//   @override
//   _TeacherCreateAlbumSelectStudentState createState() =>
//       _TeacherCreateAlbumSelectStudentState();
// }

// class _TeacherCreateAlbumSelectStudentState
//     extends State<TeacherCreateAlbumSelectStudent> {
//   List<dynamic> userList = [];
//   List<int> selectedUserList = [];

//   TeacherRepository _teacherRepository = TeacherRepository();
//   @override
//   Widget build(BuildContext context) {
//     String nameClass;
//     return MultiBlocProvider(
//       providers: [
//         BlocProvider(
//             create: (context) => CreatealbumselectstudentBloc(
//                 teacherRepository: _teacherRepository)
//               ..add(CreatealbumselectstudentEventInitial())),
//         BlocProvider.value(value: BlocProvider.of<AlbumlistingBloc>(context))
//       ],
//       child: BlocListener<CreatealbumselectstudentBloc,
//           CreatealbumselectstudentState>(
//         listener: (context, state) {
//           // TODO: implement listener
//           if (state is CreatealbumselectstudentLoaded) {
//             this.userList = state.studentList;
//           }

//           if (state is CreatealbumselectstudentListUpdated) {
//             this.selectedUserList = state.selectedClassList;
//             // print('the selected class List');
//             // print(this.selectedClassList);
//           }

//           if (state is CreatealbumselectstudentListCreateAlbumError) {
//             CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
//           }

//           if (state is CreatealbumselectstudentListCreateAlbumSuccessful) {
//             CustomSnackbarError.showErrorSnackbar(
//                 context, 'teacher_photo_album_flow.album_created_success'.tr());
//             int count = 0;
//             Navigator.popUntil(context, (route) {
//               return count++ == 4;
//             });
//             BlocProvider.of<AlbumlistingBloc>(context)
//               ..add(AlbumlistingEventInit());
//           }
//         },

//         // ),
//         child: BlocBuilder<CreatealbumselectstudentBloc,
//             CreatealbumselectstudentState>(
//           builder: (context, state) {
//             return Scaffold(
//                 backgroundColor: Colors.white,
//                 appBar: AppBar(
//                   iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
//                   backgroundColor: Color(0XFFFFFFFF),
//                   leading: IconButton(
//                     icon: Icon(Icons.chevron_left_sharp),
//                     onPressed: () {
//                       Navigator.of(context).pop();
//                     },
//                   ),
//                   elevation: 0.0,
//                   centerTitle: true,
//                   title: Text(
//                     'teacher_photo_album_flow.select_student_title'.tr(),
//                     // style: TextStyle(
//                     //     color: Color(0XFF303030),
//                     //     fontSize: 2.0 * SizeConfig.textMultiplier,
//                     //     fontWeight: FontWeight.bold),
//                     style: CustomTextStyle.appBarTitleBlack(context),
//                   ),
//                 ),
//                 // body: ListView.builder(),
//                 floatingActionButtonLocation:
//                     FloatingActionButtonLocation.centerFloat,
//                 floatingActionButtonAnimator: null,
//                 floatingActionButton: this.selectedUserList.length > 0
//                     ? SizedBox(
//                         height: 5.5 * SizeConfig.heightMultiplier,
//                         width: 70 * SizeConfig.widthMultiplier,
//                         child: ElevatedButton(
//                             style: ButtonStyle(
//                                 backgroundColor: MaterialStateProperty.all(
//                                     Color(0XFF0071BB))),
//                             onPressed: () {
//                               BlocProvider.of<CreatealbumselectstudentBloc>(
//                                   context)
//                                 ..add(
//                                   CreatealbumselectstudentCreateAlbum(
//                                     widget.albumTitle!,
//                                     widget.selectedClassList!,
//                                     this.selectedUserList,
//                                     widget.finalImageBase64List!,
//                                     widget.finalImagePathList!,
//                                     widget.coverImageIndex!,
//                                   ),
//                                 );
//                             },
//                             child: Text(
//                               'teacher_photo_album_flow.create_album_btn'.tr(),
//                               style: CustomTextStyle.floatingActionButtonText(
//                                   context),
//                             )),
//                       )
//                     : null,
//                 body: BlocBuilder<CreatealbumselectstudentBloc,
//                     CreatealbumselectstudentState>(
//                   builder: (context, state) {
//                     if (state is CreatealbumselectclassLoading) {
//                       return customLoadingScreen();
//                     }

//                     if (state is CreatealbumselectClassListCreateAlbumLoading) {
//                       return customLoadingScreen();
//                     }

//                     return ListView.separated(
//                         shrinkWrap: false,
//                         padding: EdgeInsets.only(top: 0.0),
//                         physics: const BouncingScrollPhysics(
//                             parent: AlwaysScrollableScrollPhysics()),
//                         // itemCount: 15,
//                         itemCount: this.userList.length,
//                         separatorBuilder: (BuildContext context, int index) {
//                           return Container(
//                             width: MediaQuery.of(context).size.width,
//                             decoration: BoxDecoration(
//                                 border: Border(
//                                     top: BorderSide(
//                                         width: 1.0, color: Color(0XFFE8E8E8)))),
//                           );
//                         },
//                         itemBuilder: (context, i) {
//                           if (userList[i].firstName != null) {
//                             var firstName = userList[i].firstName;
//                             var lastName = userList[i].lastName;
//                             nameClass = firstName + ' ' + lastName;
//                             // print(userList[i]);
//                           } else {
//                             nameClass = "need to be translated";
//                             // print(userList[i].firstName);
//                           }
//                           Color color = Color(
//                               0XFFEC1C24); //red (when no one is checked in)

//                           return ListTile(
//                             title: Text(
//                               nameClass,
//                               style: CustomTextStyle.bodyTextLight(context),
//                             ),
//                             trailing: this
//                                     .selectedUserList
//                                     .contains(this.userList[i].id)
//                                 ? Icon(
//                                     Icons.check,
//                                     size: 3.5 * SizeConfig.textMultiplier,
//                                     color: color,
//                                   )
//                                 : null,
//                             onTap: () {
//                               // print('class item is pressed');
//                               List<int> newSelectedClass =
//                                   this.selectedUserList;

//                               if (this
//                                   .selectedUserList
//                                   .contains(this.userList[i].id)) {
//                                 newSelectedClass.remove(this.userList[i].id);
//                               } else {
//                                 newSelectedClass.add(this.userList[i].id);
//                               }
//                               BlocProvider.of<CreatealbumselectstudentBloc>(
//                                       context)
//                                   .add(
//                                       CreatealbumselectstudentUpdateSelectionEvent(
//                                           newSelectedClass));
//                             },
//                           );
//                         });
//                   },
//                 ));
//           },
//         ),
//       ),
//     );
//   }
// }
