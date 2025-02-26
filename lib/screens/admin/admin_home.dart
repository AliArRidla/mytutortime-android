import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:mytutortime/custom_text_styles.dart';

class AdminHomeScreen extends StatefulWidget {
  const AdminHomeScreen({Key? key}) : super(key: key);

  @override
  State<AdminHomeScreen> createState() => _AdminHomeScreenState();
}

class _AdminHomeScreenState extends State<AdminHomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
        backgroundColor: Color(0XFFFFFFFF),
        elevation: 0,
        centerTitle: true,
        // toolbarHeight: 5 * SizeConfig.heightMultiplier,
        title: Text(
          'Admin Messenger',
          style: CustomTextStyle.appBarTitleBlack(context),
          // style: TextStyle(
          //     color: Color(0XFF303030),
          //     fontSize: 2.0 * SizeConfig.textMultiplier,
          //     fontWeight: FontWeight.bold),
        ),
      ),
      body: Container(
        child: Text('testing admin home page'),
      ),
    );
  }
}
