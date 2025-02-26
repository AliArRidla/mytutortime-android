import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/messengerBlocs/MessageListing/parentmessagelist_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/messenger/chat_details.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';

class MessagesPageParent extends StatefulWidget {
  @override
  _MessagesPageParentState createState() => _MessagesPageParentState();
}

class _MessagesPageParentState extends State<MessagesPageParent> {
  // FirebaseAuth auth = FirebaseAuth.instance;

  ParentRepository _parentRepository = ParentRepository();
  FirebaseService _firebaseService = FirebaseService();

  List<dynamic> chatableUserList = [];
  List<dynamic> chatableUserChatList = [];
  int currentUserId = 0;

  // getCurrentUSer() async {
  //   dynamic user = await _firebaseService.firebaseGetCurrentUSer();
  //   print('this is the current firebase user');
  //   print(user);
  // }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ParentmessagelistBloc(
          parentRepository: _parentRepository,
          firebaseService: _firebaseService,
          localnotificationsBloc:
              BlocProvider.of<LocalnotificationsBloc>(context))
        ..add(ParentmessagelistInitialEvent()),
      child: BlocListener<LocalnotificationsBloc, LocalnotificationsState>(
        listener: (context, state) {
          // TODO: implement listener
          // print('local notification state triggered on messanger page');
          // if (state is LocalnotificationsNavigateToMessagesPageList) {
          //   Navigator.push(
          //     context,
          //     MaterialPageRoute(builder: (context) => MessagesPageParent()),
          //   );
          // }
          if (state is LocalnotificationsRedirectToChatDetailScreen) {
            print('LocalnotificationsRedirectToChatDetailScreen triggered');
            BlocProvider.of<ParentmessagelistBloc>(context)
                .add(ParentmessagelistInitialEvent());
          }

          if (state is LocalnotificationsRefreshChatListingPage) {
            BlocProvider.of<ParentmessagelistBloc>(context)
                .add(ParentmessagelistInitialEvent());
          }
        },
        child: BlocListener<ParentmessagelistBloc, ParentmessagelistState>(
          listener: (context, state) {
            // TODO: implement listener
            if (state is ParentmessagelistLoaded) {
              this.chatableUserList = state.users;
              this.chatableUserChatList = state.allUsersAndChat;
              this.currentUserId = state.currentUserId;
            }

            if (state is ParentmessagelistLoadingError) {
              CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
            }
          },
          child: BlocBuilder<ParentmessagelistBloc, ParentmessagelistState>(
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
                body:
                    BlocBuilder<ParentmessagelistBloc, ParentmessagelistState>(
                  builder: (context, state) {
                    if (state is ParentmessagelistLoading) {
                      return customLoadingScreen();
                    }
                    return RefreshIndicator(
                      onRefresh: () async {
                        // print('asas');
                        BlocProvider.of<ParentmessagelistBloc>(context)
                            .add(ParentmessagelistInitialEvent());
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
                                title: SizedBox(
                                  width: MediaQuery.of(context).size.height / 6,
                                  child: Text(
                                    this.chatableUserChatList[reverseIndex]
                                        ['chatableUser']['first_name'],
                                    style: CustomTextStyle.boldLittleTitle(
                                        context),
                                  ),
                                ),
                                subtitle: this.chatableUserChatList[
                                                reverseIndex]['chatableUser']
                                            ['role_id'] ==
                                        1
                                    ? Row(
                                        children: [
                                          Text(
                                            'parent_message_page.text_admin'
                                                .tr(),
                                            style: CustomTextStyle.silentText(
                                                context),
                                          ),
                                          (this.chatableUserChatList[i]
                                                          ['chatableUser']
                                                      ['children'] !=
                                                  null)
                                              ? Text(
                                                  this.chatableUserChatList[
                                                              reverseIndex]
                                                          ['chatableUser']
                                                      ['children'],
                                                  style: CustomTextStyle
                                                      .silentText(context),
                                                )
                                              : SizedBox(),
                                        ],
                                      )
                                    : Row(
                                        children: [
                                          Text(
                                            'parent_message_page.text_teacher'
                                                .tr(),
                                            style: CustomTextStyle.silentText(
                                                context),
                                          ),
                                          (this.chatableUserChatList[
                                                              reverseIndex]
                                                          ['chatableUser']
                                                      ['children'] !=
                                                  null)
                                              ? Text(
                                                  " " +
                                                      this.chatableUserChatList[
                                                                  reverseIndex]
                                                              ['chatableUser']
                                                          ['children'],
                                                  style: CustomTextStyle
                                                          .silentText(context)
                                                      .copyWith(
                                                          color:
                                                              Colors.red[600]),
                                                )
                                              : SizedBox(),
                                        ],
                                      ),
                                trailing: this
                                            .chatableUserChatList[reverseIndex]
                                        ['chat']['newChat']
                                    ? Text(
                                        'start a new chat',
                                        style:
                                            CustomTextStyle.silentText(context),
                                      )
                                    : this.chatableUserChatList[reverseIndex]
                                                ['chat']['unreadCount'] >
                                            0
                                        ? Container(
                                            width:
                                                8 * SizeConfig.widthMultiplier,
                                            height:
                                                8 * SizeConfig.heightMultiplier,
                                            padding: EdgeInsets.all(2.0),
                                            decoration: new BoxDecoration(
                                              color: Colors.red,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Text(
                                                this
                                                    .chatableUserChatList[
                                                        reverseIndex]['chat']
                                                        ['unreadCount']
                                                    .toString(),
                                                style: TextStyle(
                                                    color: Colors.white,
                                                    overflow:
                                                        TextOverflow.ellipsis,
                                                    fontWeight:
                                                        FontWeight.bold),
                                              ),
                                            ))
                                        : SizedBox(),
                                horizontalTitleGap: 1,
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute<
                                          ParentChatDetails>(
                                      builder: (_) => MultiBlocProvider(
                                              providers: [
                                                BlocProvider.value(
                                                  value: BlocProvider.of<
                                                          ParentmessagelistBloc>(
                                                      context),
                                                ),
                                                BlocProvider.value(
                                                  value: BlocProvider.of<
                                                          LocalnotificationsBloc>(
                                                      context),
                                                ),
                                              ],
                                              child: RepositoryProvider.value(
                                                // create: (context) => _teacherRepository,
                                                value: _parentRepository,
                                                child: ParentChatDetails(
                                                  chatData:
                                                      this.chatableUserChatList[
                                                          reverseIndex],
                                                  currentUserId:
                                                      this.currentUserId,
                                                ),
                                              ))));
                                },
                              );
                            }),
                      ),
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
