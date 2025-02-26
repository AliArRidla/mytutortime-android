import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/login/login_bloc.dart';
import 'package:mytutortime/blocs/login/login_state.dart';
import 'package:mytutortime/blocs/login/login_event.dart';
import 'package:mytutortime/screens/authentication/forgot_password.dart';
import 'package:mytutortime/screens/authentication/reset_password_successful.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:email_validator/email_validator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:top_snackbar_flutter/tap_bounce_container.dart';
import 'package:top_snackbar_flutter/top_snack_bar.dart';

import 'package:mytutortime/custom_text_styles.dart';

class LoginForm extends StatefulWidget {
  @override
  _LoginFormState createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
//   Future<String?> getFcmToken() async {
//   final prefs = await SharedPreferences.getInstance();
//   print("🚀 ~ _LoginFormState ~ Future<String?>getFcmToken ~ prefs:" + prefs.toString());
  
//   return prefs.getString('fcmToken');  // Mengambil token dari SharedPreferences

// }


  final _formKey = GlobalKey<FormState>();
  bool _isButtonDisabled = true;
  // String _email;
  // String _password;
  LoginBloc? _loginBloc;

  final TextEditingController _email = TextEditingController();
  final TextEditingController _password = TextEditingController();

  void _saveForm() {
    final isValid = _formKey.currentState!.validate();
    final FormState? form = _formKey.currentState;
    if (!isValid) {
      return;
    } else {
      // _isButtonDisabled = false;
      form!.save();
      String finalEmail = this._email.text.trim().toLowerCase();
      String finalPassword = this._password.text.trim();

      context.read<LoginBloc>().add(LoginWithEmailAndPassword(
          // email: this._email.text, password: this._password.text));
          email: finalEmail,
          password: finalPassword));
    }
  }

  @override
  Widget build(BuildContext context) {
    // getFcmToken();
    this._loginBloc = context.read<LoginBloc>();
    return SizedBox(
        width: 80.0 * SizeConfig.widthMultiplier,
        child: Column(
          children: [
            BlocListener<LoginBloc, LoginState>(
              listener: (context, state) {
                if (state is LoginSuccess) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    // Scaffold.of(context).showSnackBar(
                    SnackBar(
                      backgroundColor: Colors.green,
                      content: Text('Success'),
                    ),
                  );

                  // Navigator.pop(context);
                }

                if (state is LoginError) {

                  CustomSnackbarError.showErrorSnackbar(context, state.error);
                  
                }
              },
              child: Container(),
            ),
            BlocBuilder<LoginBloc, LoginState>(
              builder: (context, state) {
                if (state is LoginLoading) {
                  return Center(
                    child: Padding(
                      padding: EdgeInsets.only(
                          top: 30 * SizeConfig.heightMultiplier,
                          bottom: 10 * SizeConfig.heightMultiplier),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

       

                return Form(
                    key: _formKey,
                    child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          SizedBox(height: 8.0 * SizeConfig.heightMultiplier),
                          TextFormField(
                            keyboardType: TextInputType.text,
                            autocorrect: false,
                            textCapitalization: TextCapitalization.none,
                            decoration: new InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFFFCA34), width: 1.5),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFC1C1C1), width: 1.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFFF0000), width: 1.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFFF0000), width: 1.0),
                                ),
                                // hintText: 'Email address',
                                hintText: tr('email_address'),
                                // hintStyle: Theme.of(context).textTheme.caption
                                hintStyle: CustomTextStyle.formPlaceholderText(
                                    context)),
                            style: CustomTextStyle.formInput(context),
                            controller: _email,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'email_required'.tr();
                              } else {
                                if (!EmailValidator.validate(value)) {
                                  return 'invalid_email'.tr();
                                }
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 2.0 * SizeConfig.heightMultiplier),
                          TextFormField(
                            obscureText: true,
                            decoration: new InputDecoration(
                                focusedBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFFFCA34), width: 1.5),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFC1C1C1), width: 1.0),
                                ),
                                errorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFFF0000), width: 1.0),
                                ),
                                focusedErrorBorder: OutlineInputBorder(
                                  borderSide: BorderSide(
                                      color: Color(0XFFFF0000), width: 1.0),
                                ),
                                hintText: 'password'.tr(),
                                // hintStyle: Theme.of(context).textTheme.caption
                                hintStyle: CustomTextStyle.formPlaceholderText(
                                    context)),
                            style: CustomTextStyle.formInput(context),
                            controller: _password,
                            validator: (value) {
                              if (value!.isEmpty) {
                                return 'password_required'.tr();
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 5.0 * SizeConfig.heightMultiplier),
                          Align(
                            alignment: Alignment.center,
                            child: InkWell(
                              // focusColor: Colors.red,
                              // hoverColor: Colors.red,
                              highlightColor: Colors.transparent,
                              child: Container(
                                // color: Colors.orange,
                                padding: EdgeInsets.all(5.0),
                                child: Text(
                                  'forgot_password',
                                  textAlign: TextAlign.center,
                                  // style: Theme.of(context).textTheme.headline6,
                                  style: CustomTextStyle.links(context),
                                ).tr(),
                              ),
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      // builder: (context) => SignupPage()),
                                      builder: (context) => ForgotPassword()),
                                  // builder: (context) => ResetPasswordSuccessful()),
                                );
                              },
                            ),
                          ),
                          SizedBox(height: 5.0 * SizeConfig.heightMultiplier),
                          Align(
                            alignment: Alignment.center,
                            child: SizedBox(
                              height: 50.0,
                              // width: double.infinity,
                              width: 70 * SizeConfig.widthMultiplier,
                              child: ElevatedButton(
                                  // disabledColor: Color(0XFFA6CEE7),
                                  style: ButtonStyle(
                                      backgroundColor:
                                          MaterialStateProperty.all(
                                              Color(0XFF0071BB)),
                                      shape: MaterialStateProperty.all<
                                          RoundedRectangleBorder>(
                                        RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(3.0),
                                          // side: BorderSide(color: Colors.red)
                                        ),
                                      )),
                                  
                                  onPressed: () => _saveForm(),
                                  
                                  child: Text(
                                    'sign_in',
                                    
                                    style: CustomTextStyle.buttonText(context),
                                  ).tr()),
                            ),
                          )
                        ]));
              },
            ),
          ],
        ));
  }
}
