import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/localNotifications/localnotifications_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/messengerBlocs/messengerDetail/teachermessagedetail_bloc.dart';
import 'package:mytutortime/blocs/teacherBlocs/messengerBlocs/messengerList/teachermessengerlist_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:timeago/timeago.dart' as timeago;

class AdminChatDetail extends StatefulWidget {
  final Map<String, dynamic> chatData;
  final int currentUserId;
  const AdminChatDetail({required this.chatData, required this.currentUserId, Key? key}) : super(key: key);

  @override
  State<AdminChatDetail> createState() => _AdminChatDetailState();
}

class _AdminChatDetailState extends State<AdminChatDetail> {
  final textController = TextEditingController();
  FirebaseService firebaseService = FirebaseService();

  String chatBoxStreamId = '';

  ScrollController _scrollController = new ScrollController();

  String chattingWith = '';

  @override
  Widget build(BuildContext context) {
    return Container();
  }
}
