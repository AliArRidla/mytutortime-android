import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'teachermessagedetail_event.dart';
part 'teachermessagedetail_state.dart';

class TeachermessagedetailBloc extends Bloc<TeachermessagedetailEvent, TeachermessagedetailState> {
  TeachermessagedetailBloc() : super(TeachermessagedetailInitial()) {
    on<TeachermessagedetailEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<TeachermessagedetailFirstMessageSent>((event, emit) => _updateChatBoxId(emit, event.chatboxId));

    on<CreateChatImageReadyevent>(
        (event, emit) => _imageSelected(emit, event.images, event.imagePaths));
  }


   Future<void> _updateChatBoxId(Emitter<TeachermessagedetailState> emit, chatboxId) async{
    emit(TeachermessagedetailChatboxIdUpdated(chatboxId));
  }

    Future<void> _imageSelected(Emitter<TeachermessagedetailState> emit,
      List<String> imageList, List<String> imagePaths) async {
    // print('reached blocs _imageSelected function');

    // imageList.forEach((imageString){
    //   // print('the image in base64 encoded string is: ');
    //   // print(imageString);
    // });

    //proceed to second step
    // - get the teacher's class list
    // emit(TeacheractivityfeedSelectClass());
    // emit(TeacheractivityfeedSelectClass());
    emit(TeachermessagedetailLoading());

    // var response = await _teacherRepository.getTeacherClasses();
    // // print('executing get teacher class list function');
    // // print(response);

    // if (response['status'] == "failed") {
    //   // yield TeacherhomeloadingError(response['message']);
    //   emit(TeacheractivityfeedSelectClassError(response['message']));
    // } else {
    //   // print('// printing from success condition');
    //   // // print(response['message']);
    //   List<dynamic> classListFinal = [];

    //   List<dynamic> classListPre = response['message'].toList();

    //   // print('// printing class list');
    //   // print(classListPre);

    //   List<dynamic> classList =
    //       classListPre.map((data) => Class.fromJson(data)).toList();

    //   // print('list of json is converted to list of objects here');
    //   // print(classList);

    //   // yield(ClassesLoaded(classList));

    //   emit(TeacheractivityfeedSelectClassLoaded(
    //       classList, imageList, imagePaths));
    // }

    // emit(TeacheractivityfeedSelectClass(imageList));
  }
}
