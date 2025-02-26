import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/eventBlocs/eventBooking/parenteventbooking_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/eventBlocs/eventListing/parenteventlisting_bloc.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/bottom_navigation.dart';
import 'package:mytutortime/screens/parent/event/parent_event_listing.dart';
import 'package:mytutortime/screens/parent/home.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
// import 'package:flutter_credit_card/flutter_credit_card.dart';
// import 'package:flutter_credit_card/credit_card_brand.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_stripe/flutter_stripe.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:developer';

import '../../../custom_var.dart';

class ParentEventBookingPage extends StatefulWidget {
  final dynamic event;
  final dynamic students;
  const ParentEventBookingPage({this.event, this.students, Key? key})
      : super(key: key);

  @override
  _ParentEventBookingPageState createState() => _ParentEventBookingPageState();
}

Future<String?> getSavedStripeToken() async {
  SharedPreferences prefs = await SharedPreferences.getInstance();
  var data = prefs.getString('stripeToken');
  return data;
}

class _ParentEventBookingPageState extends State<ParentEventBookingPage> {
  @override
  // void setState(VoidCallback fn) {
  //   // TODO: implement setState
  //   getSavedStripeToken();
  //   super.setState(fn);
  // }

  String imageUrl = '';
  List<int> noOfTicketList = [1];
  int _selectedTickets = 1;
  late double pricePerTicket;
  double totalPrice = 0.0;
  Map<String, dynamic> stripeIntent = {};
  int step = 0;
  bool paymentIntentLoading = false;
  PaymentIntent? stripeFinalPaymentIntent;

  Future<void> showPaymentSheet(
      Map<String, dynamic> stripeIntent, ParenteventbookingBloc theBloc) async {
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
    } catch (e) {
      throw Exception(e.toString());
    }
  }

  Future<void> presentPaymentSheet(
      clientSecret, ParenteventbookingBloc theBloc) async {
    try {
      await Stripe.instance.presentPaymentSheet();
    } catch (e) {
      // // print(e.toString());
    }
    confirmPayment(clientSecret, theBloc);
  }

  // Future<void> confirmPayment(
  //     clientSecret, ParenteventbookingBloc theBloc) async {
  //   try {
  //     stripeFinalPaymentIntent = await Stripe.instance
  //         .retrievePaymentIntent(stripeIntent['client_secret']);

  //     // print('invoice' + stripeIntent['client_secret'].toString());

  //     if (stripeFinalPaymentIntent!.status.toString() ==
  //         "PaymentIntentsStatus.Succeeded") {
  //       theBloc..add(ParenteventbookingPaymentSuccessful());
  //       Future.delayed(Duration(seconds: 2), () {
  //         Navigator.pushReplacement(
  //           context,
  //           MaterialPageRoute(builder: (context) => BottomNavigation()),
  //         );
  //       });
  //       showDialog<void>(
  //           context: context,
  //           builder: (BuildContext context) {
  //             return AlertDialog(
  //               title: const Text('Invoice Status Event'),
  //               content: const Text(
  //                   'The status of the invoice will be updated once the payment has been verified by the school. Thank you!'),
  //               actions: <Widget>[
  //                 InkWell(
  //                   onTap: () {
  //                     // Navigator.pop(context);
  //                   },
  //                   child: Container(
  //                     width: MediaQuery.of(context).size.width,
  //                     padding: EdgeInsets.symmetric(vertical: 10),
  //                     decoration: new BoxDecoration(
  //                       color: Colors.transparent,
  //                       borderRadius: BorderRadius.all(Radius.circular(8.0)),
  //                     ),
  //                   ),
  //                 )
  //               ],
  //             );
  //           });

  //       // theBloc..add(ParenteventbookingPaymentSuccessful());
  //       // CustomSnackbarError.showErrorSnackbar(
  //       //     context, 'Event booked successfully!');
  //       BlocProvider.of<ParenteventlistingBloc>(context)
  //         ..add(ParenteventlistingInitEvent());
  //     }
  //   } catch (e) {
  //     // print('error trying to get final payment intent');
  //     // // print(e);
  //   }
  // }

  Future<void> confirmPayment(
      clientSecret, ParenteventbookingBloc theBloc) async {
    try {
      stripeFinalPaymentIntent = await Stripe.instance
          .retrievePaymentIntent(stripeIntent['client_secret']);

      // print('Payment Intent Status: ${stripeFinalPaymentIntent!.status}');

      if (stripeFinalPaymentIntent!.status == PaymentIntentsStatus.Succeeded) {
        theBloc..add(ParenteventbookingPaymentSuccessful());
        // Future.delayed(Duration(seconds: 2), () {
        //   Navigator.pushReplacement(
        //     context,
        //     MaterialPageRoute(builder: (context) => BottomNavigation()),
        //   );
        // });
        showDialog<void>(
          context: context,
          builder: (BuildContext context) {
            return Stack(
              children: [
                GestureDetector(
                  onTap: () {
                    // Navigasi ketika di luar area kontainer diketuk

                    BlocProvider.of<ParenteventlistingBloc>(context)
                      ..add(ParenteventlistingInitEvent());
                  },
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
                AlertDialog(
                  title: Text('parent_events_flow.popup_status'.tr()),
                  content: Text('parent_events_flow.popup_description'.tr()),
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
      } else {}
    } catch (e) {
      // Handle errors
      // print('error trying to get final payment intent');
      // // print(e);
    }
  }

  @override
  Widget build(BuildContext context) {
    // print('event details');
    // print(widget.event);
    // print(widget.students);
    List<String> myList = widget.students;
    String resultWithComma = myList.join(', ');
    // String resultWithSpace = myList.join(' ');
    if (widget.event['images'] != null && widget.event['images'] != '') {
      var imageArray = jsonDecode(widget.event['images']);
      if (imageArray['url'] != null && imageArray['url'] != '') {
        this.imageUrl = imageArray['url'];
      }
    }

    if (widget.event['total_tickets_remaining'] <
        widget.event['max_tickets_per_user']) {
      noOfTicketList = [];
      for (var i = 0; i < widget.event['total_tickets_remaining']; i++) {
        noOfTicketList.add(i + 1);
      }
    } else {
      noOfTicketList = [];
      for (var i = 0; i < widget.event['max_tickets_per_user']; i++) {
        noOfTicketList.add(i + 1);
      }
    }

    // this._selectedTickets = noOfTicketList.first;
    this._selectedTickets = myList.length;

    if (widget.event['price'] != null) {
      pricePerTicket = double.parse(widget.event['price']);
      // this.totalPrice = pricePerTicket;
      int total = myList.length;
      this.totalPrice = total * pricePerTicket;
      // this.totalPrice = 9.99;
    }

    // print('final event tickets booking list');
    // // print(noOfTicketList);

    return MultiBlocProvider(
      providers: [
        BlocProvider.value(
            value: BlocProvider.of<ParenteventlistingBloc>(context)),
        BlocProvider(
          create: (context) => ParenteventbookingBloc(
              parentRepository:
                  RepositoryProvider.of<ParentRepository>(context))
            ..add(ParenteventbookingInitEvent()),
        ),
      ],
      child: BlocListener<ParenteventbookingBloc, ParenteventbookingState>(
        listener: (context, state) {
          // TODO: implement listener
          if (state is ParenteventbookingTicketSelectionUpdated) {
            this.totalPrice = state.totalPrice;
            // this._selectedTickets = state.selectedTickets;
            this._selectedTickets = myList.length;
          }

          if (state is ParenteventbookingStripeIntentError) {
            // this.stripeIntent = state.stripeClientSecret
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
            this.paymentIntentLoading = false;
          }

          if (state is ParenteventbookingError) {
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
            this.paymentIntentLoading = false;
          }

          if (state is ParenteventbookingPaymentIntentLoading) {
            this.paymentIntentLoading = true;
          }

          if (state is ParenteventbookingStripeIntentReceived) {
            this.stripeIntent = state.stripeClientSecret;
            this.paymentIntentLoading = false;
            this.showPaymentSheet(this.stripeIntent,
                BlocProvider.of<ParenteventbookingBloc>(context));
          }

          if (state is ParenteventbookingPaymentCompleted) {
            if (this.totalPrice > 0) {
              BlocProvider.of<ParenteventbookingBloc>(context)
                ..add(ParenteventbookingProcessFreeBooking(
                    widget.event['id'], this._selectedTickets));
              // Future.delayed(Duration(seconds: 2), () {
              //   Navigator.pushReplacement(
              //     context,
              //     MaterialPageRoute(builder: (context) => BottomNavigation()),
              //   );
              // });
              // Navigator.pop(context);
            } else {
              BlocProvider.of<ParenteventbookingBloc>(context)
                ..add(ParenteventbookingProcessFreeBooking(
                    widget.event['id'], this._selectedTickets));
              showDialog<void>(
                context: context,
                builder: (BuildContext context) {
                  return Stack(
                    children: [
                      GestureDetector(
                        onTap: () {
                          // Navigasi ketika di luar area kontainer diketuk

                          BlocProvider.of<ParenteventlistingBloc>(context)
                            ..add(ParenteventlistingInitEvent());
                        },
                        child: Container(
                          color: Colors.transparent,
                        ),
                      ),
                      AlertDialog(
                        title: Text('parent_events_flow.popup_status'.tr()),
                        content:
                            Text('parent_events_flow.popup_description'.tr()),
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
          }
        },
        child: BlocBuilder<ParenteventbookingBloc, ParenteventbookingState>(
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
                    'parent_events_flow.event_booking_page_title'.tr(),
                    style: CustomTextStyle.appBarTitleBlack(context),
                  ),
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerFloat,
                floatingActionButtonAnimator: null,
                floatingActionButton: this.totalPrice > 0
                    ? SizedBox(
                        height: 5.5 * SizeConfig.heightMultiplier,
                        width: 70 * SizeConfig.widthMultiplier,
                        child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    Color(0XFF0071BB))),
                            onPressed: paymentIntentLoading == false
                                ? () async {
                                    BlocProvider.of<ParenteventbookingBloc>(
                                        context)
                                      ..add(
                                        ParenteventbookingProcessPayment(
                                          this.totalPrice,
                                          widget.event['id'],
                                          this._selectedTickets,
                                          widget.event['title'],
                                        ),
                                      );

                                    if (stripeFinalPaymentIntent != null) {
                                      if (stripeFinalPaymentIntent!.status
                                              .toString() ==
                                          "PaymentIntentsStatus.Succeeded") {
                                        // add the booking
                                        BlocProvider.of<ParenteventbookingBloc>(
                                            context)
                                          ..add(
                                            ParenteventbookingProcessFreeBooking(
                                                widget.event['id'],
                                                this._selectedTickets),
                                          );
                                      }
                                    }
                                  }
                                : null,
                            child: Text(
                              'parent_events_flow.event_booking_proceed_payment'
                                  .tr(),
                              style: CustomTextStyle.floatingActionButtonText(
                                  context),
                            )),
                      )
                    : SizedBox(
                        height: 5.5 * SizeConfig.heightMultiplier,
                        width: 70 * SizeConfig.widthMultiplier,
                        child: ElevatedButton(
                            style: ButtonStyle(
                                backgroundColor: MaterialStateProperty.all(
                                    Color(0XFF0071BB))),
                            onPressed: paymentIntentLoading == false
                                ? () async {
                                    BlocProvider.of<ParenteventbookingBloc>(
                                        context)
                                      ..add(
                                          ParenteventbookingProcessFreeBooking(
                                              widget.event['id'],
                                              this._selectedTickets));
                                  }
                                : null,
                            child: Text(
                              'parent_events_flow.free_event_booking_proceed'
                                  .tr(),
                              style: CustomTextStyle.floatingActionButtonText(
                                  context),
                            )),
                      ),
                body: BlocBuilder<ParenteventbookingBloc,
                    ParenteventbookingState>(
                  builder: (context, state) {
                    return SingleChildScrollView(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: MediaQuery.of(context).size.width,
                            height: 33 * SizeConfig.heightMultiplier,
                            child: this.imageUrl != ''
                                ? Image.network(
                                    this.imageUrl,
                                    fit: BoxFit.cover,
                                  )
                                : Icon(
                                    Icons.event,
                                    size: 50 * SizeConfig.widthMultiplier,
                                  ),
                          ),
                          SizedBox(
                            height: 3 * SizeConfig.heightMultiplier,
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(horizontal: 20.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  child: Text(
                                    'parent_events_flow.event_booking_title_pretext'
                                            .tr() +
                                        this.widget.event['title'],
                                    style:
                                        CustomTextStyle.boldSmallTitle(context),
                                  ),
                                ),
                                SizedBox(
                                  height: 2 * SizeConfig.heightMultiplier,
                                ),
                                // Row(
                                //   mainAxisAlignment: MainAxisAlignment.start,
                                //   children: [
                                //     Expanded(
                                //       flex: 2,
                                //       child: Container(
                                //           child: Text(
                                //         'parent_events_flow.detail_page_label_no_of_tickets'
                                //             .tr(),
                                //         style: CustomTextStyle.silentTextLabel(
                                //             context),
                                //       )),
                                //     ),
                                //     Expanded(
                                //         flex: 1,
                                //         child: Container(
                                //           // padding: EdgeInsets.all(4.0),
                                //           child: ButtonTheme(
                                //             // alignedDropdown: true,
                                //             child: DropdownButton<int>(
                                //               isExpanded: true,
                                //               value: _selectedTickets,
                                //               items:
                                //                   this.noOfTicketList.map((e) {
                                //                 return DropdownMenuItem<int>(
                                //                   value: e,
                                //                   child: Text(e.toString()),
                                //                 );
                                //               }).toList(),
                                //               hint: Text(
                                //                   'Select number of tickets'),
                                //               onChanged: (value) {
                                //                 if (value != null &&
                                //                     value > 0) {
                                //                   BlocProvider.of<
                                //                           ParenteventbookingBloc>(
                                //                       context)
                                //                     ..add(
                                //                         ParenteventbookingTicketNoUpdated(
                                //                             value,
                                //                             pricePerTicket));
                                //                 }
                                //               },
                                //             ),
                                //           ),
                                //         ))
                                //   ],
                                // ),
                                // SizedBox(
                                //   height: 2 * SizeConfig.heightMultiplier,
                                // ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Container(
                                            margin: EdgeInsets.only(
                                                right: 20.0 *
                                                    SizeConfig.widthMultiplier),
                                            child: Text(
                                              'Student tickets',
                                              style: CustomTextStyle
                                                  .silentTextLabel(context),
                                            ),
                                          ),
                                          SizedBox(
                                            height: 0.5 *
                                                SizeConfig.heightMultiplier,
                                          ),
                                          Text(resultWithComma)
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        'x' + myList.length.toString(),
                                        style: CustomTextStyle.bodyTextLight(
                                            context),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 1 * SizeConfig.heightMultiplier,
                                ),
                                Divider(
                                  color: Colors.grey[200],
                                ),
                                SizedBox(
                                  height: 1 * SizeConfig.heightMultiplier,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                          margin: EdgeInsets.only(
                                              right: 20.0 *
                                                  SizeConfig.widthMultiplier),
                                          child: Text(
                                            'parent_events_flow.event_booking_price_per_ticket'
                                                .tr(),
                                            style:
                                                CustomTextStyle.silentTextLabel(
                                                    context),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        this.widget.event['price'],
                                        style: CustomTextStyle.bodyTextLight(
                                            context),
                                      ),
                                    )
                                  ],
                                ),
                                SizedBox(
                                  height: 1 * SizeConfig.heightMultiplier,
                                ),
                                Divider(),
                                SizedBox(
                                  height: 1 * SizeConfig.heightMultiplier,
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      flex: 2,
                                      child: Container(
                                          margin: EdgeInsets.only(
                                              right: 20.0 *
                                                  SizeConfig.widthMultiplier),
                                          child: Text(
                                            'parent_events_flow.event_booking_total_price'
                                                .tr(),
                                            style:
                                                CustomTextStyle.silentTextLabel(
                                                    context),
                                          )),
                                    ),
                                    Expanded(
                                      flex: 1,
                                      child: Text(
                                        'HKD ' + this.totalPrice.toString(),
                                        style: CustomTextStyle.boldLittleTitle(
                                            context),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                          SizedBox(
                            height: 5 * SizeConfig.heightMultiplier,
                          ),
                          SizedBox(
                            height: 10 * SizeConfig.heightMultiplier,
                          )
                        ],
                      ),
                    );
                  },
                ));
          },
        ),
      ),
    );
  }
}
