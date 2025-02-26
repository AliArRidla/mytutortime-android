import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/albumListing/albumlisting_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/createAlbumSelectClass/createalbumselectclass_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_create_album_select_student.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';

class TeacherCreateAlbumSelectClass extends StatefulWidget {
  final String? albumTitle;
  final List<String>? finalImageBase64List;
  final List<String>? finalImagePathList;
  final int? coverImageIndex;
  const TeacherCreateAlbumSelectClass(
      {this.albumTitle,
      this.finalImageBase64List,
      this.finalImagePathList,
      this.coverImageIndex,
      Key? key})
      : super(key: key);

  @override
  _TeacherCreateAlbumSelectClassState createState() =>
      _TeacherCreateAlbumSelectClassState();
}

class _TeacherCreateAlbumSelectClassState
    extends State<TeacherCreateAlbumSelectClass> {
  List<dynamic> classList = [];
  List<int> selectedClassList = [];

  TeacherRepository _teacherRepository = TeacherRepository();
  @override
  Widget build(BuildContext context) {
    // return Container(

    // );
    // print('final album title');
    // print(widget.albumTitle);

    // print('final image base64 list');
    // print(widget.finalImageBase64List);

    // print('final image path list');
    // print(widget.finalImagePathList);

    // print('coverImageIndex');
    // print(widget.coverImageIndex);
    String nameClass;
    return MultiBlocProvider(
      providers: [
        BlocProvider(
            create: (context) => CreatealbumselectclassBloc(
                teacherRepository: _teacherRepository)
              ..add(CreatealbumselectclassEventInitial())),
        BlocProvider.value(value: BlocProvider.of<AlbumlistingBloc>(context))
      ],
      child:
          BlocListener<CreatealbumselectclassBloc, CreatealbumselectclassState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is CreatealbumselectclassLoaded) {
            this.classList = state.classList;
            // print('teacher');
            // print(this.classList[0].className.className);
          }

          if (state is CreatealbumselectclassListUpdated) {
            this.selectedClassList = state.selectedClassList;
            // print('the selected class List');
            // print(this.selectedClassList);
          }

          if (state is CreatealbumselectClassListCreateAlbumError) {
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
          }

          if (state is CreatealbumselectClassListCreateAlbumSuccessful) {
            CustomSnackbarError.showErrorSnackbar(
                context, 'teacher_photo_album_flow.album_created_success'.tr());
            int count = 0;
            Navigator.popUntil(context, (route) {
              return count++ == 3;
            });
            BlocProvider.of<AlbumlistingBloc>(context)
              ..add(AlbumlistingEventInit());
          }
        },

        // ),
        child: BlocBuilder<CreatealbumselectclassBloc,
            CreatealbumselectclassState>(
          builder: (context, state) {
            return Scaffold(
                backgroundColor: Colors.white,
                appBar: AppBar(
                  iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                  backgroundColor: Color(0XFFFFFFFF),
                  leading: IconButton(
                    icon: Icon(Icons.chevron_left_sharp),
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                  ),
                  elevation: 0.0,
                  centerTitle: true,
                  title: Text(
                    'teacher_photo_album_flow.select_class_title'.tr(),
                    // style: TextStyle(
                    //     color: Color(0XFF303030),
                    //     fontSize: 2.0 * SizeConfig.textMultiplier,
                    //     fontWeight: FontWeight.bold),
                    style: CustomTextStyle.appBarTitleBlack(context),
                  ),
                ),
                // body: ListView.builder(),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                floatingActionButtonAnimator: null,
                floatingActionButton: this.selectedClassList.length > 0
                    ? SizedBox(
                        height: 5.5 * SizeConfig.heightMultiplier,
                        width: 70 * SizeConfig.widthMultiplier,
                        child: ElevatedButton(
                          style: ButtonStyle(
                              backgroundColor:
                                  MaterialStateProperty.all(Color(0XFF0071BB))),
                          onPressed: () {
                            BlocProvider.of<CreatealbumselectclassBloc>(context)
                              ..add(CreatealbumselectclassCreateAlbum(
                                  widget.albumTitle!,
                                  this.selectedClassList,
                                  widget.finalImageBase64List!,
                                  widget.finalImagePathList!,
                                  widget.coverImageIndex!));
                          },
                          child: Text(
                            'teacher_photo_album_flow.create_album_btn'.tr(),
                            style: CustomTextStyle.floatingActionButtonText(
                                context),
                          ),
                        ))
                    : null,
                body: BlocBuilder<CreatealbumselectclassBloc,
                    CreatealbumselectclassState>(
                  builder: (context, state) {
                    if (state is CreatealbumselectclassLoading) {
                      return customLoadingScreen();
                    }

                    if (state is CreatealbumselectClassListCreateAlbumLoading) {
                      return customLoadingScreen();
                    }

                    return ListView.separated(
                        shrinkWrap: false,
                        padding: EdgeInsets.only(top: 0.0),
                        physics: const BouncingScrollPhysics(
                            parent: AlwaysScrollableScrollPhysics()),
                        // itemCount: 15,
                        itemCount: this.classList.length,
                        separatorBuilder: (BuildContext context, int index) {
                          return Container(
                            width: MediaQuery.of(context).size.width,
                            decoration: BoxDecoration(
                                border: Border(
                                    top: BorderSide(
                                        width: 1.0, color: Color(0XFFE8E8E8)))),
                          );
                        },
                        itemBuilder: (context, i) {
                          if (classList[i].className != null) {
                            nameClass = classList[i].className.className;
                            // // print(nameClass);
                          } else {
                            nameClass = "need to be translated";
                          }
                          Color color = Color(
                              0XFFEC1C24); //red (when no one is checked in)

                          return ListTile(
                            title: Text(
                              nameClass,
                              style: CustomTextStyle.bodyTextLight(context),
                            ),
                            trailing: this
                                    .selectedClassList
                                    .contains(this.classList[i].id)
                                ? Icon(
                                    Icons.check,
                                    size: 3.5 * SizeConfig.textMultiplier,
                                    color: color,
                                  )
                                : null,
                            onTap: () {
                              // print('class item is pressed');
                              List<int> newSelectedClass =
                                  this.selectedClassList;

                              if (this
                                  .selectedClassList
                                  .contains(this.classList[i].id)) {
                                newSelectedClass.remove(this.classList[i].id);
                              } else {
                                newSelectedClass.add(this.classList[i].id);
                              }
                              BlocProvider.of<CreatealbumselectclassBloc>(
                                      context)
                                  .add(
                                      CreatealbumselectclassUpdateSelectionEvent(
                                          newSelectedClass));
                            },
                          );
                        });
                  },
                ));
          },
        ),
      ),
    );
  }
}
