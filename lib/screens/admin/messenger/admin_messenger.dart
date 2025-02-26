import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/adminBlocs/messengerList/admin_messenger_list_bloc.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:mytutortime/screens/admin/messenger/admin_chat_detail.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';

class AdminMessengerList extends StatefulWidget {
  const AdminMessengerList({Key? key}) : super(key: key);

  @override
  State<AdminMessengerList> createState() => _AdminMessengerListState();
}

class _AdminMessengerListState extends State<AdminMessengerList> {
  TeacherRepository _teacherRepository = TeacherRepository();
  FirebaseService _firebaseService = FirebaseService();

  List<dynamic> chatableUserList = [];
  List<dynamic> chatableUserChatList = [];
  int currentUserId = 0;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
        create: (context) => AdminMessengerListBloc(firebaseService: _firebaseService, localnotificationsBloc: BlocProvider.of<LocalnotificationsBloc>(context))..add(AdminMessengerListInitEvent()),
        child: BlocListener<LocalnotificationsBloc, LocalnotificationsState>(
          listener: (context, state) {
            if (state is LocalnotificationsRedirectToChatDetailScreen) {
              // print('LocalnotificationsRedirectToChatDetailScreen triggered on teacher');
              BlocProvider.of<AdminMessengerListBloc>(context).add(AdminMessengerListInitEvent());

              // Navigator.of(context).push(MaterialPageRoute<ParentChatDetails>(
              //   builder: (_) => BlocProvider.value(
              //       value: BlocProvider.of<ParentmessagelistBloc>(context),
              //       child: RepositoryProvider.value(
              //         // create: (context) => _teacherRepository,
              //         value: _parentRepository,
              //         child: ParentChatDetails(
              //           chatData: this.chatableUserChatList[i],
              //           currentUserId: this.currentUserId,
              //         ),
              //       ))));
            }

            if (state is LocalnotificationsRefreshChatListingPage) {
              BlocProvider.of<AdminMessengerListBloc>(context).add(AdminMessengerListInitEvent());
            }
          },
          child: BlocListener<AdminMessengerListBloc, AdminMessengerListState>(
            listener: (context, state) {
              if (state is AdminMessengerlistLoadingError) {
                CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
              }

              if (state is AdminMessengerListLoaded) {
                // print('AdminMessengerListLoaded on the message listing widget');
                // print(state.allUsersAndChat);
                this.chatableUserList = state.users;
                this.chatableUserChatList = state.allUsersAndChat;
                this.currentUserId = state.currentUserId;
                // print('current userrrid is---');
                // print(this.currentUserId);
              }
            },
            child: BlocBuilder<AdminMessengerListBloc, AdminMessengerListState>(builder: (context, state) {
              return Scaffold(
                appBar: AppBar(
                  backgroundColor: Color(0XFFFFFFFF),
                  elevation: 0,
                  centerTitle: true,
                  title: Text(
                    'Admin Messenger',
                    style: CustomTextStyle.appBarTitleBlack(context),
                  ),
                ),
                body: BlocBuilder<LocalnotificationsBloc, LocalnotificationsState>(builder: (context, state) {
                  return BlocBuilder<AdminMessengerListBloc, AdminMessengerListState>(builder: (context, state) {
                    if (state is AdminMessengerListLoading) {
                      return customLoadingScreen();
                    }

                    return RefreshIndicator(
                      onRefresh: () async {
                        // // print('asas');
                        BlocProvider.of<AdminMessengerListBloc>(context).add(AdminMessengerListInitEvent());
                      },
                      child: Container(
                        child: ListView.separated(
                            itemCount: this.chatableUserChatList.length,
                            separatorBuilder: (BuildContext context, int index) {
                              return Divider(
                                height: 1 * SizeConfig.heightMultiplier,
                                color: Color(0xFFE8E8E8),
                              );
                            },
                            itemBuilder: (ctx, i) {
                              return ListTile(
                                leading: Icon(
                                  Icons.person_rounded,
                                  size: 4 * SizeConfig.textMultiplier,
                                ),
                                title: Text(
                                  this.chatableUserChatList[i]['chatableUser']['first_name'].toString(),
                                  style: CustomTextStyle.boldLittleTitle(context),
                                ),
                                subtitle: this.chatableUserChatList[i]['chatableUser']['role_id'] == 1
                                    ? Text(
                                        'parent_message_page.text_admin'.tr(),
                                        style: CustomTextStyle.silentText(context),
                                      )
                                    : Text(
                                        'parent_message_page.text_parent'.tr(),
                                        style: CustomTextStyle.silentText(context),
                                      ),
                                trailing: this.chatableUserChatList[i]['chat']['newChat'] == true
                                    ? Text(
                                        'start a new chat',
                                        style: CustomTextStyle.silentText(context),
                                      )
                                    : this.chatableUserChatList[i]['chat']['unreadCount'] > 0
                                        ? Container(
                                            width: 8 * SizeConfig.widthMultiplier,
                                            height: 8 * SizeConfig.heightMultiplier,
                                            padding: EdgeInsets.all(2.0),
                                            decoration: new BoxDecoration(
                                              color: Colors.red,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Center(
                                              child: Text(
                                                this.chatableUserChatList[i]['chat']['unreadCount'].toString(),
                                                style: TextStyle(color: Colors.white, overflow: TextOverflow.ellipsis, fontWeight: FontWeight.bold),
                                              ),
                                            ))
                                        : SizedBox(),
                                horizontalTitleGap: 1,
                                onTap: () {
                                  Navigator.of(context).push(MaterialPageRoute<AdminChatDetail>(
                                      builder: (_) => MultiBlocProvider(
                                              providers: [
                                                BlocProvider.value(
                                                  value: BlocProvider.of<AdminMessengerListBloc>(context),
                                                ),
                                                BlocProvider.value(
                                                  value: BlocProvider.of<LocalnotificationsBloc>(context),
                                                ),
                                              ],
                                              child: RepositoryProvider.value(
                                                // create: (context) => _teacherRepository,
                                                value: _teacherRepository,
                                                child: AdminChatDetail(
                                                  chatData: this.chatableUserChatList[i],
                                                  currentUserId: this.currentUserId,
                                                ),
                                              ))));
                                },
                              );
                            }),
                      ),
                    );
                  });
                }),
              );
            }),
          ),
        ));
  }
}
