
import 'package:flutter/material.dart';
import 'package:mytutortime/blocs/authentication/authentication_bloc.dart';
import 'package:mytutortime/blocs/forgotpassword/forgotpassword_bloc.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/screens/authentication/forgot_password_form.dart';
import 'package:mytutortime/screens/authentication/login_form.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';



class ForgotPassword extends StatefulWidget {
  @override
  _ForgotPasswordState createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  @override
  Widget build(BuildContext context) {

    // return Text(
    //   'testing'
    // );
     return Scaffold(
      // backgroundColor: Color(0XFFF0F3FA),
      // appBar: AppBar(
      //   backgroundColor: Colors.transparent,
      // ),
      body: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage("assets/images/background-pattern.png"),
            fit: BoxFit.cover,
          ),
        ),
        child:  Stack(
          
            // mainAxisAlignment: MainAxisAlignment.center,
            children: [

              Positioned(
                // alignment: Alignment.topLeft,
                top:30.0,
                left:5.0,
                child: IconButton(icon: Icon(Icons.arrow_back_ios_sharp), onPressed: (){
                  // print('back button pressed!');
                  Navigator.of(context).pop();
                })),
        
              Center(
                child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            // mainAxisSize: MainAxisSize.min,

                  children: [
                    Text(
                  'forgot_password_page.title', //instructions
                  textAlign: TextAlign.center,
                  // style: TextStyle(
                  //   fontFamily: 'MuliBlack',
                  //   fontSize: 4.0 * SizeConfig.textMultiplier,
                  //   fontWeight: FontWeight.bold,
                  //   color: Color(0XFF303030),
                  // ),
                  // style: Theme.of(context).textTheme.headline1,
                  style: CustomTextStyle.pageTitle(context),
                ).tr(),
                Container(
                  padding: EdgeInsets.only(top: 2 * SizeConfig.heightMultiplier),
                  width: 60 * SizeConfig.widthMultiplier,
                  child: Text(
                    'forgot_password_page.instructions', //instructions
                    textAlign: TextAlign.center,
                    // style: TextStyle(
                    //   fontFamily: 'MuliLight',
                    //   fontSize: 1.8 * SizeConfig.textMultiplier,
                    //   fontWeight: FontWeight.bold,
                    //   color: Color(0XFF303030),
                    // ),
                    style: CustomTextStyle.instructionText(context),
                  ).tr(),
                ),
                BlocProvider(
                  create: (context) {
                    return ForgotpasswordBloc(
                        authenticationRepository:
                            RepositoryProvider.of<AuthenticationRepository>(
                                context),
                        authenticationBloc: context.read<AuthenticationBloc>());
                  },
                  child: ForgotPasswordForm(),
                )
                  ]
                ),
              )
              
            ],
          ),

      ),
    );
  }
}