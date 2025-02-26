// import 'dart:convert';
// import 'dart:developer';

// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter/src/foundation/key.dart';
// import 'package:flutter/src/widgets/container.dart';
// import 'package:flutter/src/widgets/framework.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:mytutortime/blocs/parentBlocs/noticeboardBlocs/noticeboardListing/parentnoticeboardlising_bloc.dart';
// import 'package:mytutortime/custom_text_styles.dart';
// import 'package:mytutortime/repositories/parent_repository.dart';
// import 'package:mytutortime/screens/widgets/snackbar_error.dart';
// import 'package:mytutortime/size_config.dart';

// class NoticeDetailForm extends StatefulWidget {
//   final dynamic noticeDetails;
//   final dynamic titleForm;
//   const NoticeDetailForm({this.noticeDetails, this.titleForm, Key? key})
//       : super(key: key);

//   @override
//   State<NoticeDetailForm> createState() => _NoticeDetailFormState();
// }

// class _NoticeDetailFormState extends State<NoticeDetailForm> {
//   bool alreadyPress = false;
//   ParentRepository _parentRepository = ParentRepository();
//   List<dynamic> listDynamic = [];
//   dynamic listForm = [];
//   List<String> labelValueName = [
//     'pertama',
//     'kedua',
//     'ketiga',
//     'keempat',
//     'kelima',
//     'keenam',
//     'ketujuh'
//   ];
//   List<String> textValueName = [
//     'pertama',
//     'kedua',
//     'ketiga',
//     'keempat',
//     'kelima',
//     'keenam',
//     'ketujuh'
//   ];

//   List<String> selectValueName = [
//     'pertama',
//     'kedua',
//     'ketiga',
//     'keempat',
//     'kelima',
//     'keenam',
//     'ketujuh'
//   ];

//   List<TextEditingController> _textControllers =
//       List.generate(50, (index) => TextEditingController());
//   List<TextEditingController> _selectControllers =
//       List.generate(50, (index) => TextEditingController());

//   Future<void> handleDataSend(BuildContext context, Map resultMap) async {
//     bool success =
//         await _parentRepository.postFormNotice(widget.noticeDetails, resultMap);
//     if (success) {
//       alreadyPress = false;
//       CustomSnackbarError.showErrorSnackbar(context, 'Fail to send form data!');
//     } else {
//       alreadyPress = true;
//       CustomSnackbarError.showErrorSnackbar(context, 'Success send form data!');
//       // Future.delayed(Duration(seconds: 4), () {
//       //   Navigator.pop(context);
//       // });
//     }
//   }

//   @override
//   Widget build(BuildContext context) {
//     String updatedJsonStrText = '';
//     String updatedJsonStrSelect = '';
//     List<Map<String, dynamic>> mapList = [];
//     // counterText += 1;
//     // // print(counterText);

//     // List<String> options = ['Option 1', 'Option 2', 'Option 3', 'Option 4'];
//     dynamic listCustom = [
//       {'label': 'Option 1'},
//     ];
//     List<String> options = listCustom[0].values.toList();
//     String? selectedOption = options[0];

//     return BlocProvider(
//         create: (context) =>
//             ParentnoticeboardlisingBloc(parentRepository: _parentRepository)
//               ..add(ParentnoticeboardlisingForm(widget.noticeDetails)),
//         child: BlocListener<ParentnoticeboardlisingBloc,
//             ParentnoticeboardlisingState>(
//           listener: (context, state) {
//             if (state is ParentnoticeboardlistingLoadedForm) {
//               listDynamic = state.noticesForm;
//               listForm = listDynamic[0]['form_fields'];
//               if (listForm != null) {
//                 setState(() {
//                   // print("di ulang");
//                 });
//               }
//             }
//           },
//           child: Scaffold(
//             backgroundColor: Colors.white,
//             appBar: AppBar(
//               iconTheme: IconThemeData(color: Color(0XFFEC1C24)),
//               backgroundColor: Color(0XFFFFFFFF),
//               leading: IconButton(
//                 icon: Icon(Icons.chevron_left_sharp),
//                 onPressed: () {
//                   Navigator.of(context).pop();
//                 },
//               ),
//               elevation: 0.0,
//               centerTitle: true,
//               title: Text(
//                 widget.titleForm,
//                 style: CustomTextStyle.appBarTitleBlack(context),
//               ),
//             ),
//             body: Container(
//               margin: EdgeInsets.symmetric(horizontal: 30),
//               child: SingleChildScrollView(
//                 child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: List.generate(listForm.length, (index) {
//                       // // print(counterText);
//                       if (listForm[index]['type'] == 'select') {
//                         listCustom = listForm[index]['values'];
//                         return Padding(
//                             padding: const EdgeInsets.only(bottom: 10),
//                             child: DropdownButtonFormField<String>(
//                               decoration: InputDecoration(
//                                   focusedBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFC1C1C1), width: 1.5),
//                                   ),
//                                   enabledBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFC1C1C1), width: 1.0),
//                                     // Color(0XFFFFCA34)
//                                   ),
//                                   errorBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFFF0000), width: 1.0),
//                                   ),
//                                   focusedErrorBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFFF0000), width: 1.0),
//                                   ),
//                                   fillColor: Colors.white,
//                                   // hintText: 'Email address',
//                                   hintText: listForm[index]['label'],
//                                   // hintStyle: Theme.of(context).textTheme.caption
//                                   hintStyle:
//                                       CustomTextStyle.formPlaceholderText(
//                                           context)),
//                               style: CustomTextStyle.formInput(context),

//                               value: selectedOption!.isNotEmpty
//                                   ? null
//                                   : selectedOption,
//                               items: listCustom
//                                   .map<DropdownMenuItem<String>>((option) {
//                                     return DropdownMenuItem<String>(
//                                       value: option['value'],
//                                       child: Text(option['label']),
//                                     );
//                                   })
//                                   .toSet()
//                                   .toList(), // Ensure unique values
//                               onChanged: (newValue) {
//                                 setState(() {
//                                   selectValueName[index] =
//                                       listForm[index]['name'];
//                                   selectedOption = newValue;
//                                   _selectControllers[index].text = newValue!;
//                                 });
//                               },
//                             ));
//                       } else if (listForm[index]['type'] == 'header') {
//                         labelValueName[index] = listForm[index]['label'];
//                         if (labelValueName.length != 0) {
//                           String labelV = '''
//                                           {                                            
//                                             "header": ""
//                                           }
//                                         ''';
//                           Map<String, dynamic> jsonData = json.decode(labelV);
//                           Map<String, dynamic> duplicatedMap =
//                               Map<String, dynamic>.from(jsonData);
//                           duplicatedMap['header'] = listForm[index]['label'];
//                           updatedJsonStrText = json.encode(duplicatedMap);
//                           var updatedJsonStrTextDecode =
//                               json.decode(updatedJsonStrText);
//                           mapList.add(updatedJsonStrTextDecode);
//                         }
//                         // mapList.add(listForm[index]);

//                         return Padding(
//                           padding: const EdgeInsets.only(bottom: 10, top: 20),
//                           child: Text(
//                             listForm[index]['label'],
//                             style: CustomTextStyle.appBarTitleBlack(context),
//                           ),
//                         );
//                       } else if (listForm[index]['type'] == 'text') {
//                         return Padding(
//                             padding: const EdgeInsets.only(bottom: 10),
//                             child: TextField(
//                               onSubmitted: (value) {
//                                 // _textControllers[index].text;
//                                 if (value == '') {
//                                   // print("can not null");
//                                 }
//                               },
//                               keyboardType: TextInputType.text,
//                               autocorrect: false,
//                               textCapitalization: TextCapitalization.none,
//                               decoration: new InputDecoration(
//                                   focusedBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFFFCA34), width: 1.5),
//                                   ),
//                                   enabledBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFC1C1C1), width: 1.0),
//                                   ),
//                                   errorBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFFF0000), width: 1.0),
//                                   ),
//                                   focusedErrorBorder: OutlineInputBorder(
//                                     borderSide: BorderSide(
//                                         color: Color(0XFFFF0000), width: 1.0),
//                                   ),
//                                   // hintText: 'Email address',
//                                   hintText: (listForm[index]['value'] != null)
//                                       ? listForm[index]['value']
//                                       : listForm[index]['label'],
//                                   // hintStyle: Theme.of(context).textTheme.caption
//                                   hintStyle:
//                                       CustomTextStyle.formPlaceholderText(
//                                           context)),
//                               style: CustomTextStyle.formInput(context),
//                               onChanged: (value) {
//                                 textValueName[index] = listForm[index]['name'];
//                               },
//                               controller: _textControllers[index],
//                             ));
//                       } else if (listForm[index]['type'] == 'button') {
//                         return Center(
//                           child: Container(
//                               margin: EdgeInsets.only(
//                                   top: 1 * SizeConfig.heightMultiplier),
//                               width: 70 * SizeConfig.widthMultiplier,
//                               height: 5.5 * SizeConfig.heightMultiplier,
//                               child: TextButton(
//                                 style: ButtonStyle(
//                                     backgroundColor: MaterialStateProperty.all(
//                                         Color(0xff0071BB))),
//                                 child: Text(listForm[index]['label'],
//                                     style: CustomTextStyle.buttonText(context)),
//                                 onPressed: () {
//                                   // looping which data is not null

//                                   for (var i = 0; i < 50; i++) {
//                                     if (_textControllers[i].text != '') {
//                                       String textV = '''
//                                           {                                            
//                                             "text-field": ""
//                                           }
//                                         ''';

//                                       Map<String, dynamic> jsonData =
//                                           json.decode(textV);
//                                       //add new map
//                                       Map<String, dynamic> duplicatedMap =
//                                           Map<String, dynamic>.from(jsonData);
//                                       duplicatedMap['text-field'] =
//                                           _textControllers[i].text;
//                                       // duplicatedMap['name'] = textValueName[i];
//                                       updatedJsonStrText =
//                                           json.encode(duplicatedMap);
//                                       var updatedJsonStrTextDecode =
//                                           json.decode(updatedJsonStrText);
//                                       // better we push to on 1 map when the condition access this
//                                       mapList.add(updatedJsonStrTextDecode);
//                                       // // print(updatedJsonStrText);
//                                     }

//                                     if (_selectControllers[i].text != '') {
//                                       String selectV = '''
//                                           {                                            
                                            
//                                           }
//                                         ''';
//                                       Map<String, dynamic> jsonData =
//                                           json.decode(selectV);
//                                       Map<String, dynamic> duplicatedSelectMap =
//                                           Map<String, dynamic>.from(jsonData);
//                                       List<dynamic> values = listCustom;
//                                       for (var k = 0; k < values.length; k++) {
//                                         if (values[k]['value'] ==
//                                             _selectControllers[i].text) {
//                                           duplicatedSelectMap['value'] =
//                                               values[k]['value'];
//                                           updatedJsonStrSelect =
//                                               json.encode(duplicatedSelectMap);
//                                         }
//                                       }
//                                       var updatedJsonStrSelectDecode =
//                                           json.decode(updatedJsonStrSelect);
//                                       mapList.add(updatedJsonStrSelectDecode);
//                                       // // print(updatedJsonStrSelect);
//                                     }
//                                     // for (var i = 0; i < listForm.length; i++) {
//                                     // if (listForm[index]['type'] == 'header') {
//                                     //   // print(listForm[index]);
//                                     //   // print(index);
//                                     //   // mapList.add(listForm[i]);
//                                     // } else {
//                                     //   // print(false);
//                                     // }
//                                     // }

//                                     // for (var i = 0; i < listForm.length; i++) {
//                                     // if (listForm[index]['type'] == 'header') {
//                                     //   // print(listForm[index]);
//                                     //   // print(index);
//                                     //   // mapList.add(listForm[i]);
//                                     // } else {
//                                     //   // print(false);
//                                     // }
//                                     // }
//                                   }
//                                   Map<String, dynamic> resultMap = {
//                                     "form_data": mapList,
//                                   };

//                                   List<Map<String, dynamic>> formDataList =
//                                       resultMap['form_data'];
//                                   Map<String, dynamic> mergedFormData = {};
//                                   formDataList.forEach((formData) {
//                                     formData.forEach((key, value) {
//                                       if (mergedFormData.containsKey(key)) {
//                                         String newKey = '$key-2';
//                                         mergedFormData[newKey] = value;
//                                       } else {
//                                         mergedFormData[key] = value;
//                                       }
//                                     });
//                                   });

//                                   Map<String, dynamic> newJsonData = {
//                                     'form_data': mergedFormData,
//                                   };

//                                   // // print(mapList.length);
//                                   // mapList.add(listForm[index]);
//                                   // mapList.insert(
//                                   //     mapList.length, listForm[index]);
//                                   // print("""""" "object" """""");
//                                   // print(resultMap);
//                                   // print(newJsonData);
//                                   // print("""""" "object" """""");
//                                   // // print(resultMap);
//                                   if (!alreadyPress) {
//                                     handleDataSend(context, newJsonData);
//                                   } else {
//                                     // print("already press");
//                                     CustomSnackbarError.showErrorSnackbar(
//                                         context, 'You have sent data before!');
//                                   }

//                                   // push to backend
//                                   // // print(mapList);
//                                 },
//                               )),
//                         );
//                       } else {
//                         return SizedBox();
//                       }
//                     })),
//               ),
//             ),
//           ),
//         ));
//   }
// }
