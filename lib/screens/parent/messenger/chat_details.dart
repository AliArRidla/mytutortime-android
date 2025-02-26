import 'dart:async';
import 'dart:convert';
import 'dart:ffi';
import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/messengerBlocs/MessageListing/parentmessagelist_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/messengerBlocs/chatDetail/parentchatdetail_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/screens/teacher/messenger/teacher_photo_detail.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:url_launcher/url_launcher.dart';
import 'package:uuid/uuid.dart';

class ParentChatDetails extends StatefulWidget {
  final Map<String, dynamic> chatData;
  final int currentUserId;
  const ParentChatDetails(
      {required this.chatData, required this.currentUserId, Key? key})
      : super(key: key);

  @override
  _ParentChatDetailsState createState() => _ParentChatDetailsState();
}

class _ParentChatDetailsState extends State<ParentChatDetails> {
  bool imageSelected = false;
  File? selectedFile;
  File? imageFile;
  Map<dynamic, dynamic> selectedFileName = {};
  final textController = TextEditingController();
  FirebaseService firebaseService = FirebaseService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  String chatBoxStreamId = '';

  ScrollController _scrollController = new ScrollController();

  String chattingWith = '';

  sendMessage(theBloc) async {
    FocusScope.of(context).unfocus();
    // print('send a new message from parent');
    // print(textController.text);

    if (textController.text == '') {
      return;
    }

    if (this.chatBoxStreamId == "") {
      // print('PARENT no chat_id is present, so should be a new chat');
      String chatboxId = await firebaseService.createChatAndSendFirstMessage(
          textController.text, widget.chatData['chatableUser']['id']);
      if (chatboxId != '') {
        theBloc..add(ParentmessagedetailFirstMessageSent(chatboxId));
      }

      textController.clear();
    } else {
      // print('chat_id is available:');
      // print(this.chatBoxStreamId);

      await firebaseService.sendMessageToExistingChat(
          textController.text, this.chatBoxStreamId);
      textController.clear();
    }
    // Timer(
    //   Duration(milliseconds: 500),
    //   () => _scrollController.jumpTo(_scrollController.position.maxScrollExtent),
    // );
  }

  void markMessagesAsRead() async {
    await firebaseService.markMessagesAsReadByUser(this.chatBoxStreamId);
  }

  Future<bool> _onWillPop(ParentmessagelistBloc theBloc) async {
    print("object will pop");
    // return true;
    if (this.chatBoxStreamId != '') {
      markMessagesAsRead();
    }
    theBloc.add(ParentmessagelistInitialEvent());
    BlocProvider.of<LocalnotificationsBloc>(context)
        .add(LocalnotificationsEventUserEnteredChatDetailScreen(''));
    return true;
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (widget.chatData['chat'] != "" &&
        widget.chatData['chat']['newChat'] == false) {
      this.chatBoxStreamId = widget.chatData['chat']['chat_id'];

      BlocProvider.of<LocalnotificationsBloc>(context).add(
          LocalnotificationsEventUserEnteredChatDetailScreen(
              widget.chatData['chat']['chat_id']));

      markMessagesAsRead();
    }
  }

  @override
  void dispose() {
    // TODO: implement dispose
    _scrollController.dispose();
    textController.dispose();
    super.dispose();
  }

  Future selectFile(theBloc) async {
    // print('select a file to upload');

    FilePickerResult? result = await FilePicker.platform.pickFiles(
      allowMultiple: false,
      type: FileType.custom,
      allowedExtensions: ['pdf', 'doc'],
    );
    if (result != null) {
      // File file = File(result.files.single.path!);
      PlatformFile file = result.files.first;
      // print('file is selected*');
      // print(file);
      // print(file.size); //in Bytes
      if (file.size > 5000000) {
        CustomSnackbarError.showErrorSnackbar(
            context, 'teacher_noticeboard_flow.file_size_exceeded'.tr());
      } else {
        selectedFile = File(file.path!);
        // print(selectedFile);
        // selectedFile = file.path!;
        // selectedFile = file;
        // theBloc
        var name = file.name;
        selectedFileName = {
          'name': file.name,
          'size': file.size,
          'path': file.path!,
          'extension': file.extension
        };
        // theBloc..add(TeachercreatenoticeFileSelectionUpdated(selectedFile));
        if (selectedFile!.path != '' && this.chatBoxStreamId == "") {
          String chatboxId =
              await firebaseService.createChatAndSendFirstMessageFile(
            selectedFileName,
            selectedFile,
            widget.chatData['chatableUser']['id'],
          );
          // print("--------------");
          // print("file tidak kosong");
          // print("--------------");
          if (chatboxId != '') {
            theBloc..add(ParentmessagedetailFirstMessageSent(chatboxId));
            // BlocProvider.of<ParentmessagedetailBloc>(context)..add(ParentchatdetailFirstMessageSent(chatboxId));
          }
        } else {
          // print("==========================");
          // print("memiliki file tapi sudah ada");
          // print("===========================");
          if (selectedFile!.path != '') {
            await firebaseService.sendMessageToExistingFile(
                selectedFileName, selectedFile, this.chatBoxStreamId);
          } else {
            await firebaseService.sendMessageToExistingChat(
                textController.text, this.chatBoxStreamId);
          }
        }
        // print(file.name.toString());
      }
    } else {
      // User canceled the picker
    }
  }

  Future selectImage(theBloc) async {
    Navigator.of(context).pop();
    ImagePicker _picker = ImagePicker();
    await _picker.pickImage(source: ImageSource.gallery).then((xFile) {
      if (xFile != null) {
        imageFile = File(xFile.path);
        // print(imageFile);
        // uploadImage();
      }
    });
    if (imageFile!.path != '' && this.chatBoxStreamId == "") {
      String chatboxId =
          await firebaseService.createChatAndSendFirstMessageImage(
        imageFile,
        widget.chatData['chatableUser']['id'],
      );
      // print("--------------");
      // print("gambar tidak kosong");
      // print("--------------");
      if (chatboxId != '') {
        theBloc..add(ParentmessagedetailFirstMessageSent(chatboxId));
      }
    } else {
      // print("==========================");
      // print("memiliki gambar tapi sudah ada");
      // print("===========================");
      if (imageFile!.path != '') {
        await firebaseService.sendMessageToExistingImage(
            imageFile, this.chatBoxStreamId);
      } else {
        await firebaseService.sendMessageToExistingChat(
            textController.text, this.chatBoxStreamId);
      }
    }
  }

  bottomActionSheet(theBloc) async {
    return showModalBottomSheet(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        // clipBehavior: Clip.antiAliasWithSaveLayer,
        context: context,
        builder: (context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Center(
                    child: Container(
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.all(Radius.circular(20)),
                          color: Color(0XFFE8E8E8)),
                      // color: Color(0XFFE8E8E8),
                      width: 16 * SizeConfig.widthMultiplier,
                      height: 0.5 * SizeConfig.heightMultiplier,
                    ),
                  ),
                ),
              ),
              ListTile(
                leading: new Icon(
                  Icons.image_outlined,
                  color: Color(0xFFFFCA34),
                ),
                title: new Text(
                  'parent_message_page.text_parent_photo'.tr(),
                  style: CustomTextStyle.bottomActionsheetOptionsText(context),
                ),
                onTap: () {
                  // selectImagefromGallery(theBloc);

                  // selectImage(theBloc, "gallery");
                  selectImage(theBloc);

                  // Navigator.pop(context);
                },
              ),
              ListTile(
                leading: new Icon(
                  TutorTimeIcons.noun_document_791786,
                  color: Color(0xFF94DB79),
                ),
                title:
                    new Text('parent_message_page.text_parent_document'.tr()),
                onTap: () {
                  Navigator.pop(context);
                  // capturNewImage(theBloc);
                  // selectImage(theBloc, "camera");
                  // selectImage();
                  selectFile(theBloc);
                },
              ),
            ],
          );
        });
  }

  @override
  Widget build(BuildContext context) {
    // // print('chat data in detail page:');

    // // print(widget.chatData);

    // // print('current user id is: ');
    // // print(widget.currentUserId);

    this.chattingWith = widget.chatData['chatableUser']['first_name'];

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
          value: BlocProvider.of<ParentmessagelistBloc>(context),
        ),
        BlocProvider(
          create: (context) => ParentmessagedetailBloc(),
        ),
      ],
      child: BlocListener<ParentmessagedetailBloc, ParentmessagedetailState>(
        listener: (context, state) {
          if (state is ParentmessagedetailChatboxIdUpdated) {
            // print('the chatboxId parent has been udated');
            this.chatBoxStreamId = state.chatboxId;
            BlocProvider.of<ParentmessagelistBloc>(context)
              ..add(ParentmessagelistInitialEvent());
          }
        },
        child: WillPopScope(
          onWillPop: () {
            return _onWillPop(BlocProvider.of<ParentmessagelistBloc>(context));
          },
          child: Scaffold(
            backgroundColor: Color(0XFFFFFFFF),
            appBar: AppBar(
              backgroundColor: Color(0XFFFFFFFF),
              iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
              elevation: 0,
              centerTitle: true,
              title: Text(
                this.chattingWith,
                style: CustomTextStyle.appBarTitleBlack(context),
              ),
              leading: IconButton(
                icon: Icon(Icons.chevron_left_sharp),
                onPressed: () {
                  BlocProvider.of<ParentmessagelistBloc>(context)
                    ..add(ParentmessagelistInitialEvent());
                  _onWillPop(BlocProvider.of<ParentmessagelistBloc>(context));
                  Navigator.of(context).pop();
                },
              ),
            ),
            // bottomNavigationBar: Container(
            //   padding: EdgeInsets.all(8.0),
            //   height: 50,
            //   color: Colors.red,
            //   child: TextFormField(
            //     keyboardType: TextInputType.text,
            //   ),
            // ),
            body:
                BlocBuilder<ParentmessagedetailBloc, ParentmessagedetailState>(
              builder: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                        child: this.chatBoxStreamId != ''
                            ? StreamBuilder<QuerySnapshot>(
                                stream: FirebaseFirestore.instance
                                    .collection(
                                        'chats/$chatBoxStreamId/messages')
                                    .orderBy('sentAt', descending: true)
                                    .snapshots(),
                                builder: (context, snapshot) {
                                  
                                  if (snapshot.hasData) {
                                    return ListView.builder(
                                        controller: _scrollController,
                                        itemCount: snapshot.data!.docs.length,
                                        reverse: true,
                                        shrinkWrap: true,
                                        itemBuilder: (context, index) {
                                          DocumentSnapshot doc =
                                              snapshot.data!.docs[index];
                                              print("the message is " + doc[
                                                                    'message']);
                                          // print(doc.toString());
                                          // return Text(doc['message']);
                                          // print('the time is ');
                                          // // print(doc['sentAt'].)
                                          Timestamp t = doc['sentAt'];
                                          DateTime parsedDateTime = t.toDate();
                                          // DateTime.fromMillisecondsSinceEpoch(timestamp * 1000);
                                          // print(parsedDateTime);
                                          // Map<String,dynamic> sentAt = doc['sentAt'].toDateTime();
                                          // // print(sentAt);

                                          return Align(
                                            alignment: doc['fromUser'] ==
                                                    widget.currentUserId
                                                ? Alignment.centerRight
                                                : Alignment.centerLeft,
                                            child: Container(
                                              decoration: BoxDecoration(
                                                // border: Border.all(),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                color: doc['fromUser'] ==
                                                        widget.currentUserId
                                                    ? Color(0XFFF7ECF6)
                                                    : Color(
                                                        0XFFEAF8E4), // use instead of BorderRadius.all(Radius.circular(20))
                                              ),
                                              padding: EdgeInsets.all(12.0),
                                              margin: EdgeInsets.only(
                                                  top: 20.0,
                                                  left: 8.0,
                                                  right: 8.0),
                                              child: Stack(
                                                children: [
                                                  Container(
                                                    width: 70 *
                                                        SizeConfig
                                                            .widthMultiplier,
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .end,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .spaceBetween,
                                                      children: [
                                                        doc['type'] == "text"
                                                            ? Expanded(
                                                                child: Text(doc[
                                                                    'message']))
                                                            : doc['type'] ==
                                                                    "img"
                                                                ? GestureDetector(
                                                                    onTap: () {
                                                                      Navigator
                                                                          .push(
                                                                        context,
                                                                        MaterialPageRoute(
                                                                            builder: (context) =>
                                                                                MessagePhotoDetail(imageUrl: doc['message'])),
                                                                      );
                                                                    },
                                                                    child:
                                                                        Container(
                                                                      // height: 300,
                                                                      width:
                                                                          200,
                                                                      alignment:
                                                                          Alignment
                                                                              .center,
                                                                      child: doc['message'] !=
                                                                              ""
                                                                          ? CachedNetworkImage(
                                                                              fit: BoxFit.fitWidth,
                                                                              imageUrl: doc['message'],
                                                                              placeholder: (context, url) => CircularProgressIndicator(),
                                                                              errorWidget: (context, url, error) => Icon(Icons.error),
                                                                            )
                                                                          // Image.network(
                                                                          //     doc['message'])

                                                                          : CircularProgressIndicator(),
                                                                    ),
                                                                  )
                                                                : GestureDetector(
                                                                    onTap: () {
                                                                      var encode =
                                                                          Uri.parse(
                                                                              doc['message']);
                                                                      // print(
                                                                          // "file clicked");
                                                                      // print(doc[
                                                                          // 'message']);
                                                                      launchUrl(
                                                                          encode);
                                                                    },
                                                                    child: Row(
                                                                      children: [
                                                                        IconButton(
                                                                            onPressed:
                                                                                () {
                                                                              // var encode =
                                                                              //     Uri.parse(doc['message']);
                                                                              // // print("file clicked");
                                                                              // // print(doc['message']);
                                                                              // launchUrl(encode);
                                                                            },
                                                                            icon: doc['message'].contains('.pdf')
                                                                                ? Icon(TutorTimeIcons.icons_invoice_pdf, size: 3 * SizeConfig.textMultiplier, color: Color.fromARGB(255, 247, 37, 37))
                                                                                : Icon(TutorTimeIcons.noun_document_791786, size: 3 * SizeConfig.textMultiplier, color: Color(0XFF0071BB))),
                                                                        SizedBox(
                                                                          width:
                                                                              MediaQuery.of(context).size.height / 5.5,
                                                                          child:
                                                                              Text(
                                                                            doc["title"]['name'],
                                                                            style:
                                                                                CustomTextStyle.silentTextMedium(context).copyWith(
                                                                              color: Colors.black54,
                                                                            ),
                                                                          ),
                                                                        )
                                                                      ],
                                                                    ),
                                                                  ),
                                                        Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .end,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .end,
                                                          children: [
                                                            Container(
                                                                child: Text(
                                                              timeago.format(
                                                                  parsedDateTime),
                                                              style: CustomTextStyle
                                                                  .silentTinyText(
                                                                      context),
                                                            ))
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  )
                                                ],
                                              ),
                                            ),
                                          );
                                        });
                                  } else {
                                    return Text("No data");
                                  }
                                },
                              )
                            : SizedBox()),
                    Container(
                        decoration: BoxDecoration(
                            border: Border(
                                top: BorderSide(
                                    width: 1.0, color: Color(0XffE8E8E8)))),
                        padding: EdgeInsets.only(bottom: 10.0, top: 10.0),
                        margin: EdgeInsets.only(top: 8.0),
                        height: 14 * SizeConfig.heightMultiplier,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          // crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 2,
                              child: IconButton(
                                  onPressed: () {
                                    // ParentmessagelistBloc
                                    // bottomActionSheet(
                                    //     BlocProvider.of<ParentmessagelistBloc>(
                                    //         context));

                                    bottomActionSheet(BlocProvider.of<
                                        ParentmessagedetailBloc>(context));
                                  },
                                  icon: Icon(
                                    TutorTimeIcons.icons_plus,
                                    size: 3 * SizeConfig.textMultiplier,
                                    color: Color(0XFFEC1C24),
                                  )),
                            ),
                            Expanded(
                              flex: 6,
                              child: Container(
                                // height: 4 * SizeConfig.heightMultiplier,
                                padding: EdgeInsets.all(0.0),
                                child: TextFormField(
                                  // scrollPadding: EdgeInsets.all(4.0),
                                  controller: textController,
                                  maxLines: null,
                                  // style: TextStyle(fontSize: 10),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    hintText: 'parent_message_page.text_hint_typing'.tr(),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(14.0),
                                    ),
                                    focusColor: Color(0XFFF7ECF6),
                                    fillColor: Color(0XFFE8E8E8),
                                    focusedBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.0)),
                                        borderSide: BorderSide(
                                            color: Color(0XFFE8E8E8))),
                                    enabledBorder: OutlineInputBorder(
                                        borderRadius: BorderRadius.all(
                                            Radius.circular(10.0)),
                                        borderSide: BorderSide(
                                            color: Color(0XFFE8E8E8))),
                                  ),
                                ),
                              ),
                            ),
                            Expanded(
                                flex: 2,
                                child: IconButton(
                                  icon: Icon(Icons.send_sharp,
                                      size: 3 * SizeConfig.textMultiplier,
                                      color: Color(0XFFEC1C24)),
                                  onPressed: () {
                                    this.sendMessage(BlocProvider.of<
                                        ParentmessagedetailBloc>(context));
                                  },
                                ))
                          ],
                        ))
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
