import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/authentication/authentication_bloc.dart';
import 'package:mytutortime/blocs/login/login_bloc.dart';
import 'package:mytutortime/blocs/login/login_state.dart';
import 'package:mytutortime/blocs/login/login_event.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:mytutortime/screens/parent/bottom_navigation.dart';
import 'package:mytutortime/services/firebase_service.dart';
import 'package:mytutortime/size_config.dart';
import 'package:easy_localization/easy_localization.dart';
import '../../blocs/login/login_bloc.dart';
import 'login_form.dart';
import 'package:mytutortime/custom_text_styles.dart';





class LoginPage extends StatelessWidget {

  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: Color(0XFFF0F3FA),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: MediaQuery.of(context).size.width > 500 ? AssetImage("assets/images/background-pattern-ipad.png") : AssetImage("assets/images/background-pattern.png"),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'login_page_title',
                textAlign: TextAlign.center,
                // style: TextStyle(
                //   fontFamily: 'MuliBlack',
                //   fontSize: 4.0 * SizeConfig.textMultiplier,
                //   // fontWeight: FontWeight.bold,
                //   color: Color(0XFF303030),
                // ),
                // style: Theme.of(context).textTheme.headline1
                style: CustomTextStyle.pageTitle(context),
              ).tr(),
              BlocProvider(
                create: (context) {
                  return LoginBloc(
                      authenticationRepository:
                          RepositoryProvider.of<AuthenticationRepository>(context),
                      authenticationBloc: context.read<AuthenticationBloc>(),firebaseService: RepositoryProvider.of<FirebaseService>(context));
                },
                child: LoginForm(),
              )
            ],
          ),
        ),
      ),
    );
  }
}


