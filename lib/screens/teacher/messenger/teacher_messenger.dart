import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/messengerBlocs/messengerList/teachermessengerlist_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/teacher/messenger/teacher_chat_detail.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';

class TeacherMessengerList extends StatefulWidget {
  const TeacherMessengerList({Key? key}) : super(key: key);

  @override
  _TeacherMessengerListState createState() => _TeacherMessengerListState();
}

class _TeacherMessengerListState extends State<TeacherMessengerList> {
  TeacherRepository _teacherRepository = TeacherRepository();
  FirebaseService _firebaseService = FirebaseService();

  List<dynamic> chatableUserList = [];
  List<dynamic> chatableUserChatList = [];
  int currentUserId = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    // this.getCurrentUSer();
    // print('messenger page LocalnotificationsBloc hashcode is');
    // print(identityHashCode(BlocProvider.of<LocalnotificationsBloc>(context)));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TeachermessengerlistBloc(
          teacherRepository: _teacherRepository,
          firebaseService: _firebaseService,
          localnotificationsBloc:
              BlocProvider.of<LocalnotificationsBloc>(context))
        ..add(TeachermessengerlistInitEvent()),
      child: BlocListener<LocalnotificationsBloc, LocalnotificationsState>(
        listener: (context, state) {
          // TODO: implement listener
print("localnotifications state is");
print(state);
          if (state is LocalnotificationsRedirectToChatDetailScreen) {
            print(
                'LocalnotificationsRedirectToChatDetailScreen triggered on teacher');
            BlocProvider.of<TeachermessengerlistBloc>(context)
                .add(TeachermessengerlistInitEvent());
          }

          if (state is LocalnotificationsRefreshChatListingPage) {
            BlocProvider.of<TeachermessengerlistBloc>(context)
                .add(TeachermessengerlistInitEvent());
          }
        },
        child:
            BlocListener<TeachermessengerlistBloc, TeachermessengerlistState>(
          listener: (context, state) {
            // TODO: implement listener
            if (state is TeachermessengerlistLoaded) {
              this.chatableUserList = state.users;
              this.chatableUserChatList = state.allUsersAndChat;
              this.currentUserId = state.currentUserId;
            }

            if (state is TeachermessengerlistLoadingError) {
              CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
            }
          },
          child:
              BlocBuilder<TeachermessengerlistBloc, TeachermessengerlistState>(
            builder: (context, state) {
              return Scaffold(
                backgroundColor: Color(0XFFFFFFFF),
                appBar: AppBar(
                  backgroundColor: Color(0XFFFFFFFF),
                  elevation: 0,
                  centerTitle: true,
                  title: Text(
                    'parent_message_page.title'.tr(),
                    style: CustomTextStyle.appBarTitleBlack(context),
                  ),
                ),
                body: BlocBuilder<LocalnotificationsBloc,
                    LocalnotificationsState>(
                  builder: (context, state) {
                    return BlocBuilder<TeachermessengerlistBloc,
                        TeachermessengerlistState>(
                      builder: (context, state) {
                        if (state is TeachermessengerlistLoading) {
                          return customLoadingScreen();
                        }
                        return RefreshIndicator(
                          onRefresh: () async {
                            // print('asas');
                            BlocProvider.of<TeachermessengerlistBloc>(context)
                                .add(TeachermessengerlistInitEvent());
                          },
                          child: Container(
                            child: ListView.separated(
                                itemCount: this.chatableUserChatList.length,
                                separatorBuilder:
                                    (BuildContext context, int index) {
                                  return Divider(
                                    height: 1 * SizeConfig.heightMultiplier,
                                    color: Color(0xFFE8E8E8),
                                  );
                                },
                                itemBuilder: (ctx, i) {
                                  int reverseIndex =
                                      this.chatableUserChatList.length - 1 - i;
                                  return ListTile(
                                    leading: Icon(
                                      Icons.person_rounded,
                                      size: 4 * SizeConfig.textMultiplier,
                                    ),
                                    title: Row(
                                      children: [
                                        SizedBox(
                                          width: MediaQuery.of(context)
                                                  .size
                                                  .height /
                                              6,
                                          child: Text(
                                            this.chatableUserChatList[
                                                    reverseIndex]
                                                ['chatableUser']['first_name'],
                                            // this.chatableUserChatList[i]
                                            //     ['chatableUser']['first_name'],
                                            style:
                                                CustomTextStyle.boldLittleTitle(
                                                    context),
                                          ),
                                        ),
                                      ],
                                    ),
                                    subtitle: this.chatableUserChatList[i]
                                                ['chatableUser']['role_id'] ==
                                            1
                                        ? Text(
                                            'parent_message_page.text_admin'
                                                .tr(),
                                            style: CustomTextStyle.silentText(
                                                context),
                                          )
                                        : Row(
                                            children: [
                                              Text(
                                                'parent_message_page.text_parent'
                                                    .tr(),
                                                style:
                                                    CustomTextStyle.silentText(
                                                        context),
                                              ),
                                              SizedBox(
                                                width: 10,
                                              ),
                                              (this.chatableUserChatList[i]
                                                              ['chatableUser']
                                                          ['children'] !=
                                                      null)
                                                  ? SizedBox(
                                                      width:
                                                          MediaQuery.of(context)
                                                                  .size
                                                                  .height /
                                                              6,
                                                      child: Text(
                                                        " " +
                                                            // this
                                                            //     .chatableUserChatList[
                                                            //         i][
                                                            //         'chatableUser']
                                                            //         ['children']
                                                            //     .toString()
                                                            //     .replaceAll(
                                                            //         '[', '')
                                                            //     .replaceAll(
                                                            //         ']', ''),
                                                            this
                                                                .chatableUserChatList[
                                                                    reverseIndex]
                                                                    [
                                                                    'chatableUser']
                                                                    ['children']
                                                                .toString()
                                                                .replaceAll(
                                                                    '[', '')
                                                                .replaceAll(
                                                                    ']', ''),
                                                        style: CustomTextStyle
                                                                .silentText(
                                                                    context)
                                                            .copyWith(
                                                                color: Colors
                                                                    .red[600]),
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        maxLines: 2,
                                                      ),
                                                    )
                                                  : SizedBox(),
                                            ],
                                          ),
                                    trailing: this.chatableUserChatList[
                                                    reverseIndex]['chat']
                                                ['newChat'] ==
                                            true
                                        // this.chatableUserChatList[i]['chat']
                                        //             ['newChat'] ==
                                        //         true
                                        ? Text(
                                            'start a new chat',
                                            style: CustomTextStyle.silentText(
                                                context),
                                          )
                                        :
                                        // this.chatableUserChatList[i]
                                        //                 ['chat']
                                        //             ['unreadCount'] >
                                        //         0
                                        this.chatableUserChatList[reverseIndex]
                                                    ['chat']['unreadCount'] >
                                                0
                                            ? Container(
                                                width: 8 *
                                                    SizeConfig.widthMultiplier,
                                                height: 8 *
                                                    SizeConfig.heightMultiplier,
                                                padding: EdgeInsets.all(2.0),
                                                decoration: new BoxDecoration(
                                                  color: Colors.red,
                                                  shape: BoxShape.circle,
                                                ),
                                                child: Center(
                                                  child: Text(
                                                    // this
                                                    //     .chatableUserChatList[
                                                    //         reverseIndex]
                                                    //         ['chat']
                                                    //         ['unreadCount']
                                                    //     .toString(),
                                                    this
                                                        .chatableUserChatList[
                                                            reverseIndex]
                                                            ['chat']
                                                            ['unreadCount']
                                                        .toString(),
                                                    style: TextStyle(
                                                        color: Colors.white,
                                                        overflow: TextOverflow
                                                            .ellipsis,
                                                        fontWeight:
                                                            FontWeight.bold),
                                                  ),
                                                ))
                                            : SizedBox(),
                                    horizontalTitleGap: 1,
                                    onTap: () {
                                      Navigator.of(context).push(
                                          MaterialPageRoute<TeacherChatDetails>(
                                              builder: (_) => MultiBlocProvider(
                                                      providers: [
                                                        BlocProvider.value(
                                                          value: BlocProvider
                                                              .of<TeachermessengerlistBloc>(
                                                                  context),
                                                        ),
                                                        BlocProvider.value(
                                                          value: BlocProvider
                                                              .of<LocalnotificationsBloc>(
                                                                  context),
                                                        ),
                                                      ],
                                                      child: RepositoryProvider
                                                          .value(
                                                        // create: (context) => _teacherRepository,
                                                        value:
                                                            _teacherRepository,
                                                        child:
                                                            TeacherChatDetails(
                                                          chatData:
                                                              this.chatableUserChatList[
                                                                  reverseIndex],
                                                          // this.chatableUserChatList[
                                                          //     i],
                                                          currentUserId: this
                                                              .currentUserId,
                                                        ),
                                                      ))));
                                    },
                                  );
                                }),
                          ),
                        );
                      },
                    );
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
