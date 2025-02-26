import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/albumListing/albumlisting_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/photoAlbumBlocs/createAlbumcover/createalbumcover_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/screens/teacher/photoAlbum/teacher_create_album_select_class.dart';
import 'package:mytutortime/size_config.dart';

class TeacherCreateAlbumCover extends StatefulWidget {
  final String? albumTitle;
  final List<String>? finalImageBase64List;
  final List<String>? finalImagePathList;

  const TeacherCreateAlbumCover(
      {this.albumTitle,
      this.finalImageBase64List,
      this.finalImagePathList,
      Key? key})
      : super(key: key);

  @override
  _TeacherCreateAlbumCoverState createState() =>
      _TeacherCreateAlbumCoverState();
}

class _TeacherCreateAlbumCoverState extends State<TeacherCreateAlbumCover> {
  bool nextButton = false;
  List<int> selectedAlbumCoverImageIndexList = [];

  @override
  Widget build(BuildContext context) {
    // print('reached select album cover image');
    // print('finalImageBase64List: ');

    // print(widget.finalImageBase64List);
    // print(widget.finalImagePathList);

    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CreatealbumcoverBloc(),
        ),
        BlocProvider.value(value: BlocProvider.of<AlbumlistingBloc>(context))
      ],
      child: BlocListener<CreatealbumcoverBloc, CreatealbumcoverState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is CreatealbumcoverUpdated) {
            this.selectedAlbumCoverImageIndexList =
                state.selectedImageIndexList;
            // print('the selected image index is: ');
            // print(this.selectedAlbumCoverImageIndexList);
          }
        },
        child: BlocBuilder<CreatealbumcoverBloc, CreatealbumcoverState>(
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
                  'teacher_photo_album_flow.select_cover_title'.tr(),
                  // style: TextStyle(
                  //     color: Color(0XFF303030),
                  //     fontSize: 2.0 * SizeConfig.textMultiplier,
                  //     fontWeight: FontWeight.bold),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
              ),
              floatingActionButtonLocation:
                  FloatingActionButtonLocation.centerFloat,
              floatingActionButtonAnimator: null,
              floatingActionButton: selectedAlbumCoverImageIndexList.length > 0
                  ? SizedBox(
                      height: 5.5 * SizeConfig.heightMultiplier,
                      width: 70 * SizeConfig.widthMultiplier,
                      child: ElevatedButton(
                        style: ButtonStyle(
                            backgroundColor:
                                MaterialStateProperty.all(Color(0XFF0071BB))),
                        onPressed: () {
                          // Navigator.push(
                          //   context,
                          //   MaterialPageRoute(
                          //       builder: (context) =>
                          //           TeacherCreateAlbumSelectClass(
                          //             albumTitle: widget.albumTitle,
                          //             finalImageBase64List:
                          //                 widget.finalImageBase64List,
                          //             finalImagePathList:
                          //                 widget.finalImagePathList,
                          //             coverImageIndex:
                          //                 selectedAlbumCoverImageIndexList[0],
                          //           )),
                          //   // builder: (context) => UpdateAccountSuccessful()),
                          // );

                          Navigator.of(context).push(
                              MaterialPageRoute<TeacherCreateAlbumSelectClass>(
                                  builder: (_) => BlocProvider.value(
                                      value: BlocProvider.of<AlbumlistingBloc>(
                                          context),
                                      child: TeacherCreateAlbumSelectClass(
                                        albumTitle: widget.albumTitle,
                                        finalImageBase64List:
                                            widget.finalImageBase64List,
                                        finalImagePathList:
                                            widget.finalImagePathList,
                                        coverImageIndex:
                                            selectedAlbumCoverImageIndexList[0],
                                      ))));
                        },
                        // child: Text(
                        //   'teacher_photo_album_flow.next_btn'.tr(),
                        //   style:
                        //       CustomTextStyle.floatingActionButtonText(context),
                        // ),
                        child: Text(
                          'teacher_photo_album_flow.create_album_btn'.tr(),
                          style:
                              CustomTextStyle.floatingActionButtonText(context),
                        ),
                      ),
                    )
                  : null,
              body: Padding(
                padding: const EdgeInsets.all(0.0),
                child: GridView.builder(
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisSpacing: 1,
                        mainAxisSpacing: 1,
                        crossAxisCount: 3),
                    // gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                    //     maxCrossAxisExtent: 150,
                    //     childAspectRatio: 2 / 2,
                    //     crossAxisSpacing: 5,
                    //     mainAxisSpacing: 5),
                    itemCount: widget.finalImagePathList!.length,
                    itemBuilder: (BuildContext ctx, index) {
                      return GestureDetector(
                        child: Stack(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              child: Image.file(
                                File(widget.finalImagePathList![index]),
                                fit: BoxFit.cover,
                                width: double.infinity,
                              ),
                              // decoration: BoxDecoration(
                              //     color: Colors.amber,
                              //     borderRadius: BorderRadius.circular(15)),
                            ),
                            selectedAlbumCoverImageIndexList.contains(index)
                                ? Positioned(
                                    top: 0,
                                    left: 0,
                                    child: Container(
                                      height: MediaQuery.of(context).size.width,
                                      width: MediaQuery.of(context).size.height,
                                      color: Color.fromRGBO(0, 0, 0, 0.6),
                                    ))
                                : SizedBox(
                                    height: 0,
                                  ),
                            selectedAlbumCoverImageIndexList.contains(index)
                                ? Positioned(
                                    bottom: SizeConfig.heightMultiplier * 1,
                                    right: SizeConfig.widthMultiplier * 2,
                                    child: Icon(
                                      Icons.check,
                                      color: Colors.white,
                                    ))
                                : SizedBox(
                                    height: 0,
                                  ),
                          ],
                        ),
                        onTap: () {
                          List<int> newSelectedImageIndex = [index];
                          BlocProvider.of<CreatealbumcoverBloc>(context)
                            ..add(CreatealbumcoverSelectionUpdated(
                                newSelectedImageIndex));
                        },
                      );
                    }),
              ));
        }),
      ),
    );
  }
}
