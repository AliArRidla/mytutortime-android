import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/forgotpassword/forgotpassword_bloc.dart';
import 'package:mytutortime/blocs/forgotpassword/forgotpassword_state.dart';
import 'package:mytutortime/blocs/forgotpassword/forgotpassword_event.dart';
import 'package:mytutortime/screens/authentication/reset_password_successful.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:email_validator/email_validator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:top_snackbar_flutter/custom_snack_bar.dart';
import 'package:mytutortime/custom_text_styles.dart';

class ForgotPasswordForm extends StatefulWidget {
  @override
  _ForgotPasswordFormState createState() => _ForgotPasswordFormState();
}

class _ForgotPasswordFormState extends State<ForgotPasswordForm> {
  final _formKey = GlobalKey<FormState>();
  bool _isButtonDisabled = true;
  // String _email;
  // String _password;
  ForgotpasswordBloc? _forgotPasswordBloc;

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

      // print('all good to go!');
      // // print('the email is '+_email);
      // // print('the password is '+_password);
      context
          .read<ForgotpasswordBloc>()
          .add(ForgotpasswordResetButton(this._email.text));

      // this._forgotPasswordBloc.add(LoginWithEmailAndPassword(email: this._email,password: this._password));
      // context.read<AuthenticationBloc>().add();
    }
  }

  _showCupertinoDialog(BuildContext context, String title, String message) {
    return showDialog(
        context: context,
        builder: (_) => new CupertinoAlertDialog(
              title: new Text(title),
              content: new Text(message),
              actions: <Widget>[
                ElevatedButton(
                  child: Text('ok'),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                )
              ],
            ));
  }

  @override
  Widget build(BuildContext context) {
    this._forgotPasswordBloc = context.read<ForgotpasswordBloc>();
    return SizedBox(
        width: 80.0 * SizeConfig.widthMultiplier,
        child: Column(
          children: [
            BlocListener<ForgotpasswordBloc, ForgotpasswordState>(
              listener: (context, state) {
                if (state is ForgotpasswordError) {
                  CustomSnackbarError.showErrorSnackbar(
                      context, state.error!.tr());
                }

                if (state is ForgotpasswordSuccessful) {
                  //naviate to the next page

                  Navigator.of(context).pushReplacement(
                    MaterialPageRoute(
                        builder: (context) => ResetPasswordSuccessful()),
                  );
                  // Navigator.of(context).push(MaterialPageRoute(builder: (context) => ResetPasswordSuccessful()));

                }
                // if (state is LoginSuccess) {
                //   // ScaffoldMessenger.of(context).showSnackBar(
                //   Scaffold.of(context).showSnackBar(
                //     SnackBar(
                //       backgroundColor: Colors.green,
                //       content: Text('Success'),
                //     ),
                //   );

                //   // Navigator.pop(context);
                // }

                // if (state is LoginError) {
                //   // ScaffoldMessenger.of(context).showSnackBar(
                //   //   SnackBar(
                //   //     backgroundColor: Colors.green,
                //   //     content: Text(state.error),
                //   //   ),
                //   // );

                //   // this._showMaterialDialog(context, 'Error', state.error);
                //   // this._showCupertinoDialog(context, 'Error', state.error);

                //   // showTopSnackBar(
                //   //       context,
                //   //       CustomSnackBar.error(
                //   //         message:
                //   //             state.error,
                //   //       ),
                //   //     );

                //       showTopSnackBar(
                //         context,
                //         Positioned(
                //           top:0.0,
                //           left: 0.0,
                //           width: double.infinity,
                //           child: Container(
                //             height: 30.0,
                //             // color: Color(0XFFFFCA34),
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(10),
                //               color: Color(0XFFFFCA34),
                //             ),
                //             child: Center(
                //               child: Text(state.error, style: TextStyle(
                //                 fontFamily: 'MuliLight',
                //                 fontWeight: FontWeight.normal,
                //                 fontSize: 1.8 * SizeConfig.textMultiplier,
                //                 color: Color(0XFF303030),
                //                 decoration: TextDecoration.none),
                //                 textAlign: TextAlign.center,
                //                 ),
                //             ))
                //         )
                //       );
                // }
                // return Scaffold.of(context).showSnackBar(
                //   SnackBar(
                //     backgroundColor: Colors.green,
                //     content: Text('normal state'),
                //   ),
                // );
                // // print('bloc listener');

                // return Container(
                //   width: 0.0,
                //   height: 0.0,
                // );
              },
              child: Container(),
            ),
            BlocBuilder<ForgotpasswordBloc, ForgotpasswordState>(
              builder: (context, state) {
                // if (state is LoginLoading) {
                //   return Center(
                //     child: Padding(
                //       padding: EdgeInsets.only(
                //           top: 30 * SizeConfig.heightMultiplier,
                //           bottom: 10 * SizeConfig.heightMultiplier),
                //       child: CircularProgressIndicator(),
                //     ),
                //   );
                // }

                // if(state is LoginSuccess){
                //   return BottomNavigation();
                // }
                //will be taken by the main layout page
                if (state is ForgotpasswordLoading) {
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
                          SizedBox(height: 4.0 * SizeConfig.heightMultiplier),
                          TextFormField(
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
                                hintText: tr('email_address'),
                                // hintStyle: Theme.of(context).textTheme.caption
                                hintStyle: CustomTextStyle.formPlaceholderText(
                                    context)),
                            style: CustomTextStyle.formInput(context),
                            controller: _email,
                            validator: (value) {
                              if (value!.isEmpty) {
                                // return 'email_required'.tr();
                                // CustomSnackbarError.showErrorSnackbar(context, 'email_required'.tr());
                                return 'email_required'.tr();
                              } else {
                                if (!EmailValidator.validate(value)) {
                                  // CustomSnackbarError.showErrorSnackbar(context, 'invalid_email'.tr());
                                  return 'invalid_email'.tr();
                                }
                              }
                              return null;
                            },
                          ),
                          SizedBox(height: 3.0 * SizeConfig.heightMultiplier),
                          Align(
                            alignment: Alignment.center,
                            child: InkWell(
                              child: Text(
                                'forgot_password_page.need_help',
                                textAlign: TextAlign.center,
                                // style: TextStyle(
                                //     fontFamily: 'MuliExtraBold',
                                //     fontSize: 1.4 * SizeConfig.textMultiplier,
                                //     letterSpacing:
                                //         0.2 * SizeConfig.textMultiplier),
                                // style: Theme.of(context).textTheme.subtitle1 ,
                                style: CustomTextStyle.links(context),
                              ).tr(),
                              onTap: () => {},
                            ),
                          ),
                          SizedBox(height: 3.0 * SizeConfig.heightMultiplier),
                          Align(
                            alignment: Alignment.center,
                            child: SizedBox(
                              height: 50.0,
                              // width: double.infinity,
                              width: 70 * SizeConfig.widthMultiplier,
                              child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Color(0XFF0071BB),
                                    disabledBackgroundColor: Color(0XFFA6CEE7),
                                  ),

                                  // onPressed: !_isButtonDisabled ? () => _saveForm() : null,
                                  onPressed: () => _saveForm(),
                                  // onPressed: () {
                                  //   // if (_formKey.currentState.validate()) {
                                  //   //   _saveForm();
                                  //   // } else {
                                  //   //   return null;
                                  //   // }
                                  // },
                                  child: Text('forgot_password_page.button',
                                          // style: TextStyle(color: Color(0XFFFFFFFF)),
                                          // style: Theme.of(context).textTheme.button,
                                          style: CustomTextStyle.buttonText(
                                              context))
                                      .tr()),
                            ),
                          )
                        ]));
              },
            ),
          ],
        ));
  }
}
