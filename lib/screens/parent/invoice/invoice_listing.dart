import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mytutortime/blocs/parentBlocs/invoiceBlocs/invoiceListing/parentinvoicelisting_bloc.dart';
import 'package:mytutortime/custom_loading_widget.dart';
import 'package:mytutortime/custom_text_styles.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/parent_repository.dart';
import 'package:mytutortime/screens/parent/invoice/invoice_detail.dart';
import 'package:mytutortime/screens/widgets/snackbar_error.dart';
import 'package:mytutortime/size_config.dart';
import 'package:mytutortime/tutor_time_icons_icons.dart';

class ParentInvoiceListing extends StatefulWidget {
  const ParentInvoiceListing({Key? key}) : super(key: key);

  @override
  _ParentInvoiceListingState createState() => _ParentInvoiceListingState();
}

class _ParentInvoiceListingState extends State<ParentInvoiceListing> {
  ParentRepository _parentRepository = ParentRepository();
  List<dynamic> invoiceList = [];
  final List<String> months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December'
  ];

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) =>
          ParentinvoicelistingBloc(parentRepository: _parentRepository)
            ..add(ParentinvoicelistingInitialEvent()),
      child: BlocListener<ParentinvoicelistingBloc, ParentinvoicelistingState>(
        listener: (context, state) {
          // TODO: implement listener

          if (state is ParentinvoicelistingLoadingError) {
            CustomSnackbarError.showErrorSnackbar(context, state.errorMsg);
          }

          if (state is ParentinvoicelistingLoaded) {
            this.invoiceList = state.invoiceList;
          }
        },
        child: BlocBuilder<ParentinvoicelistingBloc, ParentinvoicelistingState>(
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
                  'parent_invoices_flow.page_title'.tr(),
                  style: CustomTextStyle.appBarTitleBlack(context),
                ),
                // actions: [
                //   IconButton(
                //     icon: Icon(TutorTimeIcons.icons_filter),
                //     onPressed: (){

                //     }
                //   ),
                // ],
              ),
              body: BlocBuilder<ParentinvoicelistingBloc,
                  ParentinvoicelistingState>(
                builder: (context, state) {
                  if (state is ParentinvoicelistingLoading) {
                    return customLoadingScreen();
                  }
                  return SingleChildScrollView(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        BlocProvider.of<ParentinvoicelistingBloc>(context)
                          ..add(ParentinvoicelistingInitialEvent());
                        // return;
                      },
                      child: ListView.separated(
                          shrinkWrap: true,
                          itemCount: invoiceList.length,
                          separatorBuilder: (context, index) {
                            return Divider();
                            // return SizedBox(
                            //   height: 2 * SizeConfig.heightMultiplier,
                            // );
                          },
                          itemBuilder: (ctx, i) {
                            String invoiceStatus = '';

                            // var dFormat = DateFormat('yyyy/MM/dd');
                            // var outputDate = dFormat.parse(invoiceList[i]['period']);
                            DateTime periodDate = DateTime.parse(invoiceList[i]
                                    ['period']
                                .split('/')
                                .reversed
                                .join());

                            String monthInWords = months[periodDate.month - 1];

                            String periodInWords =
                                monthInWords + ' ' + periodDate.year.toString();

                            String studentName = " (" +
                                invoiceList[i]['child']['first_name'] +
                                ' ' +
                                invoiceList[i]['child']['last_name'] +
                                ")";

                            // print('invoice date is');
                            // print(periodDate);
                            // print(periodDate.month);
                            if (invoiceList[i]['status'] == 1) {
                              invoiceStatus =
                                  "parent_invoices_flow.invoice_paid".tr();
                            } else {
                              invoiceStatus =
                                  "parent_invoices_flow.invoice_due".tr();
                            }
                            return ListTile(
                              leading: Icon(
                                TutorTimeIcons.icons_invoice_pdf,
                                size: 6 * SizeConfig.textMultiplier,
                                color: Color(0XFF0071BB),
                              ),
                              title: Text(periodInWords + studentName),
                              trailing: Text(
                                invoiceStatus,
                                style: CustomTextStyle.silentText(context),
                              ),
                              onTap: () {
                                Navigator.of(context).push(
                                    MaterialPageRoute<ParentInvoiceDetail>(
                                        builder: (_) => BlocProvider.value(
                                            value: BlocProvider.of<
                                                    ParentinvoicelistingBloc>(
                                                context),
                                            child: RepositoryProvider.value(
                                              // create: (context) => _teacherRepository,
                                              value: _parentRepository,
                                              child: ParentInvoiceDetail(
                                                invoiceData: invoiceList[i],
                                                invoiceTitle: periodInWords,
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
    );
  }
}
