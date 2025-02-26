import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:mytutortime/blocs/parentBlocs/invoiceBlocs/invoiceListing/parentinvoicelisting_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/invoiceBlocs/invoicePayment/parentinvoicepayment_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/custom_var.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/bottom_navigation.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

class ParentInvoiceDetail extends StatefulWidget {
  final dynamic invoiceData;
  final String invoiceTitle;
  const ParentInvoiceDetail(
      {required this.invoiceData, required this.invoiceTitle, Key? key})
      : super(key: key);

  @override
  _ParentInvoiceDetailState createState() => _ParentInvoiceDetailState();
}

class _ParentInvoiceDetailState extends State<ParentInvoiceDetail> {
  List<dynamic> invoiceItems = [];
  String finalPrice = '';
  bool paymentIntentLoading = false;
  Map<String, dynamic> stripeIntent = {};
  bool isChecked = false;
  PaymentIntent? stripeFinalPaymentIntent;

  ParentRepository _parentRepository = ParentRepository();

  @override
  void initState() {
    super.initState();
    // Fetch data when the widget is initialized
    // _parentRepository.getTokenStripe();
    // var data = getSavedStripeToken();
    // print('ini ' + data.toString());
  }

  // Future<String?> getSavedStripeToken() async {
  //   SharedPreferences prefs = await SharedPreferences.getInstance();
  //   var data = prefs.getString('stripeToken');
  //   return data;
  // }

  Future<void> showPaymentSheet(Map<String, dynamic> stripeIntent,
      ParentinvoicepaymentBloc theBloc) async {
    Stripe.publishableKey = dotenv.env['STRIPE_PUBLISHABLE_KEY']!;
    try {
      await Stripe.instance.initPaymentSheet(
        paymentSheetParameters: SetupPaymentSheetParameters(
          paymentIntentClientSecret: stripeIntent['client_secret'],
          billingDetails: BillingDetails(),
          merchantDisplayName: "Tutor Time HK",
          style: ThemeMode.system,
        ),
      );
      presentPaymentSheet(stripeIntent['client_secret'], theBloc);
    } on StripeException catch (e) {
      String errorMessage = e.error.message ?? 'An unexpected error occurred.';
      CustomSnackbarError.showDangerSnackbar(context, errorMessage);
    } catch (e) {
      CustomSnackbarError.showDangerSnackbar(context, e.toString());
    }
  }

  Future<void> presentPaymentSheet(
      clientSecret, ParentinvoicepaymentBloc theBloc) async {
    try {
      await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      // // print(e.toString());
    }
    confirmPayment(clientSecret, theBloc);
  }

  // Future<void> confirmPayment(
  //     clientSecret, ParentinvoicepaymentBloc theBloc) async {
  //     print(clientSecret.toString());
  //   try {
  //     stripeFinalPaymentIntent = await Stripe.instance
  //         .retrievePaymentIntent(stripeIntent['client_secret']);

  //     if (stripeFinalPaymentIntent!.status == PaymentIntentsStatus.Succeeded) {
  //       String paymentMethodId = stripeFinalPaymentIntent!.paymentMethodId!;
  //       String paymentIntentId = stripeFinalPaymentIntent!.id;
  //       theBloc
  //         ..add(
  //             ParentinvoicepaymentSuccessful(paymentIntentId, paymentMethodId));

  //       CustomSnackbarError.showErrorSnackbar(
  //           context, 'Invoice successfully paid!');

  //       BlocProvider.of<ParentinvoicelistingBloc>(context)
  //         ..add(ParentinvoicelistingInitialEvent());
  //     } else {
  //       CustomSnackbarError.showDangerSnackbar(
  //           context, 'Invoice not successfully paid!');
  //     }
  //   } catch (e) {
  //     print('Error trying to get final payment intent');
  //     print(e);
  //   }
  // }

  Future<void> confirmPayment(
    String clientSecret, ParentinvoicepaymentBloc theBloc) async {
  try {
    // Retrieve the payment intent using the client secret
    final PaymentIntent paymentIntent =
        await Stripe.instance.retrievePaymentIntent(clientSecret);

    if (paymentIntent.status == PaymentIntentsStatus.Succeeded) {
      // Retrieve the payment method ID and intent ID
      String paymentMethodId = paymentIntent.paymentMethodId!;
      String paymentIntentId = paymentIntent.id;

      // Dispatch the success event to the bloc
      theBloc.add(ParentinvoicepaymentSuccessful(paymentIntentId, paymentMethodId));

      // Show success snackbar
      CustomSnackbarError.showErrorSnackbar(
          context, 'Invoice successfully paid!');

      // Refresh the invoice listing
      BlocProvider.of<ParentinvoicelistingBloc>(context)
          .add(ParentinvoicelistingInitialEvent());
    } else {
      // Handle failed payment
      CustomSnackbarError.showDangerSnackbar(
          context, 'Invoice not successfully paid!');
    }
  } catch (e) {
    print('Error trying to get final payment intent: $e');
    // Optionally display error to the user
    CustomSnackbarError.showDangerSnackbar(
        context, 'Something went wrong. Please try again.');
  }
}


  @override
  Widget build(BuildContext context) {
    // print(stripeTokenBaru);
    // var dataOld = _parentRepository.getTokenStripe();
    // setState(() {
    //   _parentRepository.getTokenStripe();
    // });
    // print('dataOld ' + dataOld.toString());
    Color getColor(Set<MaterialState> states) {
      const Set<MaterialState> interactiveStates = <MaterialState>{
        MaterialState.pressed,
        MaterialState.hovered,
        MaterialState.focused,
      };
      if (states.any(interactiveStates.contains)) {
        return Colors.blue;
      }
      return Colors.red;
    }

    if (widget.invoiceData['invoice_items'] != null) {
      this.invoiceItems = widget.invoiceData['invoice_items'].toList();
    }
    this.finalPrice = widget.invoiceData['total_amount'];
    // for (var i = 0; i < this.invoiceItems.length; i++) {
    //   // print('the price is : ');
    //   // print(this.invoiceItems[i]['amount']);
    //   this.finalPrice = this.finalPrice + this.invoiceItems[i]['amount'];
    // }

    // this.finalPrice = this.finalPrice / 100;

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
            value: BlocProvider.of<ParentinvoicelistingBloc>(context)),
        BlocProvider(
          create: (context) => ParentinvoicepaymentBloc(
              parentRepository:
                  RepositoryProvider.of<ParentRepository>(context)),
        ),
      ],
      child: BlocListener<ParentinvoicepaymentBloc, ParentinvoicepaymentState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is ParentinvoicepaymentStripeIntentError) {
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
            this.paymentIntentLoading = false;
          }

          if (state is ParentinvoicepaymentIntentLoading) {
            this.paymentIntentLoading = true;
          }
          if (state is ParentinvoicepaymentStripeIntentReceived) {
            this.stripeIntent = state.stripeClientSecret;
            this.paymentIntentLoading = false;
            this.showPaymentSheet(this.stripeIntent,
                BlocProvider.of<ParentinvoicepaymentBloc>(context));
          }

          if (state is ParentinvoicepaymentStripePaymentCompleted) {
            showDialog<void>(
              context: context,
              builder: (BuildContext context) {
                return Stack(
                  children: [
                    GestureDetector(
                      onTap: () {
                        // Navigasi ketika di luar area kontainer diketuk
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                              builder: (context) => BottomNavigation()),
                        );
                      },
                      child: Container(
                        color: Colors.transparent,
                      ),
                    ),
                    AlertDialog(
                      title:
                          Text('parent_invoices_flow_detail.popup_status'.tr()),
                      content: Text(
                          'parent_invoices_flow_detail.popup_description'.tr()),
                      actions: <Widget>[
                        GestureDetector(
                          onTap: () {
                            Navigator.pushReplacement(
                              context,
                              MaterialPageRoute(
                                  builder: (context) => BottomNavigation()),
                            );
                            // Navigator.pop(context);
                            // Navigator.pop(context);

                            // BlocProvider.of<ParentinvoicelistingBloc>(context)
                            //   ..add(ParentinvoicelistingInitialEvent());
                          },
                          child: Container(
                              width: MediaQuery.of(context).size.width,
                              padding: EdgeInsets.symmetric(vertical: 10),
                              decoration: BoxDecoration(
                                color: Color.fromARGB(255, 1, 93,
                                    154), // <-- Close the parentheses here
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15.0)),
                              ),
                              child: Center(
                                child: Text(
                                  'Exit', // Add your button text here
                                  style: TextStyle(color: Colors.white),
                                ),
                              )),
                        )
                      ],
                    ),
                  ],
                );
              },
            );
          }
        },
        child: BlocBuilder<ParentinvoicepaymentBloc, ParentinvoicepaymentState>(
          builder: (context, state) {
            return Scaffold(
              backgroundColor: Colors.white,
              appBar: AppBar(
                iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
                backgroundColor: Color(0XFFFFFFFF),
                leading: IconButton(
                  icon: Icon(Icons.chevron_left_sharp),
                  onPressed: () {
                    Navigator.of(context).pop();
                  },
                ),
                elevation: 0.0,
                centerTitle: true,
                title: Text(
                  widget.invoiceTitle,
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
                actions: [],
              ),
              body: BlocBuilder<ParentinvoicepaymentBloc,
                  ParentinvoicepaymentState>(
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      // mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          height: 2 * SizeConfig.heightMultiplier,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                                flex: 2,
                                child: Text(
                                    'parent_invoices_flow_detail.description'
                                        .tr())),
                            Expanded(
                                child: Text(
                                    'parent_invoices_flow_detail.amount'.tr()))
                          ],
                        ),
                        Divider(
                          color: Colors.black,
                        ),
                        Container(
                          child: ListView.separated(
                            shrinkWrap: true,
                            itemCount: this.invoiceItems.length,
                            separatorBuilder: (context, index) {
                              return Divider();
                            },
                            itemBuilder: (context, index) {
                              String finalItemPrice =
                                  this.invoiceItems[index]['amount'];
                              return Row(
                                children: [
                                  Expanded(
                                      flex: 3,
                                      child: Padding(
                                        padding: const EdgeInsets.only(
                                            right: 20.0,
                                            left: 10.0,
                                            top: 10,
                                            bottom: 10),
                                        child: Text(
                                          this.invoiceItems[index]
                                              ['description'],
                                          style: CustomTextStyle.bodyTextSmall(
                                              context),
                                        ),
                                      )),
                                  Expanded(child: Text(finalItemPrice)),
                                ],
                              );
                            },
                          ),
                        ),
                        Divider(
                          color: Colors.black,
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(
                                      flex: 2,
                                      child: Text(
                                          'parent_invoices_flow.invoice_total_fee'
                                              .tr())),
                                  Expanded(
                                      child: Text(
                                    'parent_invoices_flow.pre_text_currency'
                                            .tr() +
                                        this.finalPrice,
                                    style:
                                        CustomTextStyle.bodyTextBold(context),
                                  )),
                                ],
                              ),
                              SizedBox(
                                height: 10 * SizeConfig.heightMultiplier,
                              ),
                              widget.invoiceData['invoice_link'] != null
                                  ? SizedBox(
                                      height: 5.5 * SizeConfig.heightMultiplier,
                                      width: 70 * SizeConfig.widthMultiplier,
                                      child: ElevatedButton(
                                        style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Color(0XFFE8E8E8))),
                                        onPressed: () {
                                          launch(widget
                                              .invoiceData['invoice_link']);
                                        },
                                        child: Text(
                                          'parent_invoices_flow.view_invoice_pdf'
                                              .tr(),
                                          style: TextStyle(
                                              color: Color(0XFF303030)),
                                        ),
                                      ))
                                  : SizedBox(),
                              widget.invoiceData['status'] == 0
                                  ? SizedBox(
                                      height: 10 * SizeConfig.heightMultiplier,
                                    )
                                  : SizedBox(),
                              widget.invoiceData['status'] == 0
                                  ? SizedBox(
                                      height: 5.5 * SizeConfig.heightMultiplier,
                                      width: 70 * SizeConfig.widthMultiplier,
                                      child: ElevatedButton(
                                        style: ButtonStyle(
                                            backgroundColor:
                                                MaterialStateProperty.all(
                                                    Color(0XFF0071BB))),
                                        onPressed:
                                            this.paymentIntentLoading == false
                                                ? () {
                                                    try {
                                                      showDialog(
                                                        context: context,
                                                        builder: (_) {
                                                          return BlocProvider
                                                              .value(
                                                            value: context.read<
                                                                ParentinvoicepaymentBloc>(),
                                                            child: StatefulBuilder(
                                                                builder: (context,
                                                                    setState) {
                                                              return AlertDialog(
                                                                title: Text(
                                                                    'parent_invoices_flow_detail.text_popup'
                                                                        .tr(),
                                                                    style: CustomTextStyle
                                                                        .pageSubtitle(
                                                                            context)),
                                                                content:
                                                                    SingleChildScrollView(
                                                                  child: Column(
                                                                    crossAxisAlignment:
                                                                        CrossAxisAlignment
                                                                            .start,
                                                                    children: [
                                                                      Text(
                                                                        'parent_invoices_flow_detail.description_popup'
                                                                            .tr(),
                                                                        style: CustomTextStyle.bodyTextLight(
                                                                            context),
                                                                      ),
                                                                      Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment.center,
                                                                        children: [
                                                                          Checkbox(
                                                                            checkColor:
                                                                                Colors.white,
                                                                            fillColor:
                                                                                MaterialStateProperty.resolveWith(getColor),
                                                                            value:
                                                                                isChecked,
                                                                            onChanged:
                                                                                (bool? value) {
                                                                              setState(() {
                                                                                isChecked = value!;
                                                                                // // print(isChecked);
                                                                              });
                                                                            },
                                                                          ),
                                                                          Flexible(
                                                                            child:
                                                                                Text(
                                                                              'parent_invoices_flow_detail.popup_checkbox'.tr(),
                                                                              style: CustomTextStyle.bodyTextLight(context),
                                                                              maxLines: 2,
                                                                              overflow: TextOverflow.ellipsis,
                                                                            ),
                                                                          ),
                                                                        ],
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ),
                                                                actionsAlignment:
                                                                    MainAxisAlignment
                                                                        .center,
                                                                actions: <Widget>[
                                                                  Container(
                                                                      margin: EdgeInsets.only(
                                                                          bottom: 3.5 *
                                                                              SizeConfig
                                                                                  .heightMultiplier),
                                                                      height: 5.5 *
                                                                          SizeConfig
                                                                              .heightMultiplier,
                                                                      width: 70 *
                                                                          SizeConfig
                                                                              .widthMultiplier,
                                                                      child:
                                                                          ElevatedButton(
                                                                        style: ButtonStyle(
                                                                            backgroundColor: isChecked
                                                                                ? MaterialStateProperty.all(Color(0XFF0071BB))
                                                                                : MaterialStateProperty.all(Color.fromARGB(255, 115, 115, 115))),
                                                                        onPressed: isChecked
                                                                            ? this.paymentIntentLoading == false
                                                                                ? () async {
                                                                                    Navigator.pop(context);
                                                                                    BlocProvider.of<ParentinvoicepaymentBloc>(context).add(ParentinvoicepaymentProcessPayment(double.parse(this.finalPrice), widget.invoiceData['id'], widget.invoiceData['ref_no']));

                                                                                    // if (stripeFinalPaymentIntent != null) {
                                                                                    //   if (stripeFinalPaymentIntent!.status.toString() == "PaymentIntentsStatus.Succeeded") {
                                                                                    //     Navigator.pop(context);
                                                                                    //   }
                                                                                    // } else {
                                                                                    //   print("already checked fail");
                                                                                    // }

                                                                                    // print(widget.invoiceData['ref_no']);
                                                                                  }
                                                                                : null
                                                                            : this.paymentIntentLoading == false
                                                                                ? () {
                                                                                    CustomSnackbarError.showErrorSnackbar(context, "Please check it first");
                                                                                    // print("diaksess payment++=========");
                                                                                    // print(widget.invoiceData['id']);
                                                                                  }
                                                                                : null,
                                                                        child:
                                                                            Text(
                                                                          'parent_invoices_flow.pay_btn'
                                                                              .tr(),
                                                                          style:
                                                                              TextStyle(color: Colors.white),
                                                                        ),
                                                                      )),
                                                                ],
                                                              );
                                                            }),
                                                          );
                                                        },
                                                      );
                                                    } catch (e) {
                                                      Navigator.pop(context);
                                                    }
                                                  }
                                                : null,
                                        child: Text(
                                          'parent_invoices_flow.pay_btn'.tr(),
                                          style: TextStyle(color: Colors.white),
                                        ),
                                      ))
                                  : Container(
                                      padding: EdgeInsets.all(20.0),
                                      child: Text(
                                          'parent_invoices_flow.invoice_payment_completed'
                                              .tr()),
                                    )
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
