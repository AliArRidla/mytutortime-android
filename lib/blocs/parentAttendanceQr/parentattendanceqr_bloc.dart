import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'dart:convert';
import 'package:intl/intl.dart';

import 'package:mytutortime/models/child.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentattendanceqr_event.dart';
part 'parentattendanceqr_state.dart';

class ParentattendanceqrBloc extends Bloc<ParentattendanceqrEvent, ParentattendanceqrState> {
  final ParentRepository _parentRepository;
  ParentattendanceqrBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParentattendanceqrInitial()) {
    // on<ParentattendanceqrEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    on<ParentattendanceQrcodeRescan>((event, emit) => _rescan(emit));

    on<QrcodeScannedForCheckin>((event, emit) => _qrCodeScannedForCheckin(emit, event.code, event.children, event.temperatureList));

    on<QrcodeScannedForCheckout>((event, emit) => _qrCodeScannedForCheckout(emit, event.code, event.children));
  }

  // Future<void> _qrCodeScannedForCheckin(Emitter<ParentattendanceqrState> emit, code, List<Child> childList, temperatureList) async {
  //   // print('scanned data is here: ');
  //   // print(code);
  //   bool wrongSchoolBranch = false;
  //   var decodedData = jsonDecode(code);
  //   List<String> wrong_school_kids = [];

  //   Type type = decodedData.runtimeType;

  //   try {
      
  //   } catch (e) {
      
  //   }

  //   if (decodedData != null) {
  //     if (code.contains('branch')) {
  //       // print('the branch is ');
  //       // print(decodedData['branch']);

  //       // if (decodedData['date'] != null) {
  //       DateTime now = DateTime.now();
  //       DateFormat formatter = DateFormat('yyyy-MM-dd');
  //       String formatted = formatter.format(now);
  //       // print('device date is : ');
  //       // print(formatted);
  //       // if (formatted != decodedData['date']) {
  //       //   emit(ParentattendanceqrError('parent_attendance_qr_page.wrong_date'.tr()));
  //       // } else {
  //       childList.forEach((child) {
  //         // print(child.schoolId![0]);
  //         if (child.schoolId![0] != null && child.schoolId![0] != decodedData['branch']) {
  //           wrongSchoolBranch = true;
  //           wrong_school_kids.add(child.firstName!);
  //         }
  //       });

  //       if (wrongSchoolBranch) {
  //         String wrong_school_kids_string = '';
  //         if (wrong_school_kids.length > 0) {
  //           wrong_school_kids_string = wrong_school_kids.join(', ') + 'parent_attendance_qr_page.wrong_branch_multiple'.tr();
  //         } else {
  //           wrong_school_kids_string = wrong_school_kids.first.toString() + 'parent_attendance_qr_page.wrong_branch_single'.tr();
  //         }
  //         emit(ParentattendanceqrError(wrong_school_kids_string));
  //       } else {
  //         //no errors, proceed to checkin
  //         // print('all good, can proceed to checkin the students');
  //         List<int> childrenListId = [];
  //         childList.forEach((chld) {
  //           childrenListId.add(chld.id!);
  //         });
  //         // print('final childlist for checkin ');
  //         // print(childrenListId);
  //         // print('final chil temperature');
  //         // print(temperatureList);
  //         var responseData = await _parentRepository.postAttendance(childrenListId, temperatureList);

  //         if (responseData['status'] == "failed") {
  //           emit(ParentattendanceqrError(responseData['message']));
  //         } else {
  //           emit(ParentattendanceqrSuccessful(responseData['message'], "checkin"));
  //         }
  //       }
  //       //   }
  //       // }
  //     } else {
  //       emit(ParentattendanceqrError('invalid QR code'));
  //     }
  //   }
  //   emit(ParentattendanceqrScanned(code));
  // }

  
  Future<void> _qrCodeScannedForCheckin(Emitter<ParentattendanceqrState> emit, code, List<Child> childList, temperatureList) async {
  // Initialize necessary variables
  bool wrongSchoolBranch = false;
  List<String> wrong_school_kids = [];

  // Error handling for the QR code data
  try {
    // Check if the code is valid before attempting to decode
    if (code == null || code.isEmpty) {
      emit(ParentattendanceqrError('Invalid or empty QR code'));
      return;
    }

    // Try decoding the QR code
    var decodedData = jsonDecode(code);
     print('result QR code ' + code.toString());
     print('result QR code decode ' + decodedData.toString());
     

    // Check if the decoded data is valid and has the required fields
    if (decodedData != null && decodedData is Map && decodedData.containsKey('branch')) {
      // Check the current date
      print('result QR code step 2 decode ' + decodedData.toString());
      DateTime now = DateTime.now();
      DateFormat formatter = DateFormat('yyyy-MM-dd');
      String formatted = formatter.format(now);

      // Verify the branch in the decoded data
      childList.forEach((child) {
        if (child.schoolId![0] != null && child.schoolId![0] != decodedData['branch']) {
          wrongSchoolBranch = true;
          wrong_school_kids.add(child.firstName!);
        }
      });

      // Handle wrong school branch case
      if (wrongSchoolBranch) {
        String wrong_school_kids_string = '';
        if (wrong_school_kids.length > 0) {
          wrong_school_kids_string = wrong_school_kids.join(', ') + ' ' + 'parent_attendance_qr_page.wrong_branch_multiple'.tr();
        } else {
          wrong_school_kids_string = wrong_school_kids.first.toString() + ' ' + 'parent_attendance_qr_page.wrong_branch_single'.tr();
        }
        emit(ParentattendanceqrError(wrong_school_kids_string));
      } else {
        // No errors, proceed to check-in the students
        List<int> childrenListId = childList.map((child) => child.id!).toList();

        var responseData = await _parentRepository.postAttendance(childrenListId, temperatureList);

        // Handle the response from the repository
        if (responseData['status'] == "failed") {
          emit(ParentattendanceqrError(responseData['message']));
        } else {
          emit(ParentattendanceqrSuccessful(responseData['message'], "checkin"));
        }
      }
    } else {
      // If the decoded data doesn't contain 'branch', it's an invalid QR code
      emit(ParentattendanceqrError('Invalid QR code structure'));
    }
  } catch (e) {
    // Handle any errors that occur during the decoding or validation process
    emit(ParentattendanceqrError('Error decoding QR code: ${e.toString()}'));   
    print('error QR code' + e.toString());
  }

  // Emit the final state
  emit(ParentattendanceqrScanned(code));
}

  
Future<void> _qrCodeScannedForCheckout(Emitter<ParentattendanceqrState> emit, String? code, List<Child> childList) async {
  // Initialize necessary variables
  bool wrongSchoolBranch = false;
  List<String> wrong_school_kids = [];

  try {
    // Ensure the QR code is not null or empty
    if (code == null || code.isEmpty) {
      emit(ParentattendanceqrError('Invalid or empty QR code'));
      return;
    }

    // Log the QR code for debugging
    print('Scanned QR code for checkout: $code');

    // Validate the QR code format (ensure it's a JSON object)
    if (!code.trim().startsWith('{')) {
      emit(ParentattendanceqrError('Invalid QR code format'));
      return;
    }

    // Decode the QR code
    var decodedData = jsonDecode(code);

    // Log decoded data for debugging
    print('Decoded QR code data for checkout: $decodedData');

    // Ensure decodedData is a Map and contains 'branch'
    if (decodedData is Map && decodedData.containsKey('branch')) {
      // Check current date (if necessary for validation)
      DateTime now = DateTime.now();
      DateFormat formatter = DateFormat('yyyy-MM-dd');
      String formatted = formatter.format(now);

      // Validate branch information
      for (var child in childList) {
        if (child.schoolId![0] != null && child.schoolId![0] != decodedData['branch']) {
          wrongSchoolBranch = true;
          wrong_school_kids.add(child.firstName!);
        }
      }

      // Handle wrong school branch case
      if (wrongSchoolBranch) {
        String wrong_school_kids_string = wrong_school_kids.join(', ') + ' ' + 'parent_attendance_qr_page.wrong_branch_multiple'.tr();
        emit(ParentattendanceqrError(wrong_school_kids_string));
      } else {
        // All good, proceed to check out the students
        List<int> childrenListId = childList.map((child) => child.id!).toList();

        // Log for debugging
        print('Final child list for checkout: $childrenListId');

        // Make the API call to check out the children
        var responseData = await _parentRepository.postAttendanceCheckout(childrenListId);

        // Handle API response
        if (responseData['status'] == "failed") {
          emit(ParentattendanceqrError(responseData['message']));
        } else {
          emit(ParentattendanceqrSuccessful(responseData['message'], "checkout"));
        }
      }
    } else {
      // If the decoded data doesn't contain 'branch', it’s an invalid QR code
      emit(ParentattendanceqrError('Invalid QR code structure'));
    }
  } catch (e) {
    // Catch and handle any decoding error
    emit(ParentattendanceqrError('Error decoding QR code: ${e.toString()}'));
    print('Error decoding QR code for checkout: $code');
    print('Exception: ${e.toString()}');
  }

  // Emit the final state after processing the QR code
  emit(ParentattendanceqrScanned(code!));
}




  Future<void> _rescan(Emitter<ParentattendanceqrState> emit) async {
    // print('reached bloc KLKLKLKK');
    emit(ParentattendanceqrRescan());
  }
}
