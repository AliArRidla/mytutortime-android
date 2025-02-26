import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'checkincheckouthistory_event.dart';
part 'checkincheckouthistory_state.dart';

class CheckincheckouthistoryBloc extends Bloc<CheckincheckouthistoryEvent, CheckincheckouthistoryState> {

  final ParentRepository _parentRepository;


  // ParentattendanceBloc({required parentRepository}) : _parentRepository = parentRepository, super(ParentattendanceInitial()) {


  CheckincheckouthistoryBloc({required parentRepository}) : _parentRepository = parentRepository, super(CheckincheckouthistoryInitial()) {
    // on<CheckincheckouthistoryEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    on<CheckincheckouthistoryInitialEvent>((event,emit) => _loadChildrenData(emit));
    on<CheckincheckouthistoryGetDetails>((event,emit) => _fetchAttendanceDetails(emit,event.studentId));
  }


    Future<void> _loadChildrenData(Emitter<CheckincheckouthistoryState> emit) async{


      // print('checkincheckouthistory bloc page...........');
      emit(CheckincheckouthistoryLoading());

      await Future.delayed(Duration(seconds: 1));
      // print('reached bloc _loadchildrenData function');
      var data = await _parentRepository.getChildren();
      // var data2 = await _parentRepository.getTokenStripe();

       if(data != null){
          // print('the data is ');
          // print(data['data']);

        if(data['status'] == "success"){
          List<Child> children = [];
          // List<int> selectedChildren = selectedStudentList;

          // selectedChildren.add(addStudentId);

          data['data'].forEach((kid) => children.add(Child.fromJson(kid)));

          // print('final children');
          // print(children);

          emit (CheckincheckouthistoryStudentLoaded(children));
        }else{
          emit (CheckincheckouthistoryLoadError(data['message']));
        }

       }else{
        //  print('datas is null');
         emit (CheckincheckouthistoryLoadError(data['message']));
       }
    }



    Future<void> _fetchAttendanceDetails(Emitter<CheckincheckouthistoryState> emit, studentId) async {
      // print('reached ><><>< checkincheckouthistory details bloc page...........');

      emit(CheckincheckouthistoryDetailsLoading());

      await Future.delayed(Duration(seconds: 1));
      var data = await _parentRepository.getAttendanceHistory(studentId);
      if(data != null){
        if(data['status'] == "success"){
          List<dynamic> checkinList = [];
          List<dynamic> checkoutList = [];

          data['data'].forEach((attendanceRecord){
            // print('printing each attendance record');

            // print(attendanceRecord['type']);

            if(attendanceRecord['type'] == "in"){
              checkinList.add(attendanceRecord);
            }else{
              checkoutList.add(attendanceRecord);
            }
          });
          emit(CheckincheckouthistoryDetailsLoaded(checkinList,checkoutList));
        }else{
          emit(CheckincheckouthistoryDetailsLoadingError(data['message']));

        }
      }
    }
}
