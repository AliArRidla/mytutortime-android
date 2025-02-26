import 'package:bloc/bloc.dart';
import 'dart:async';
import 'package:equatable/equatable.dart';
import 'package:image_picker/image_picker.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/models/class.dart';
import 'package:mytutortime/models/feed.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';
import 'package:rxdart/rxdart.dart';

part 'teacheractivityfeed_event.dart';
part 'teacheractivityfeed_state.dart';

class TeacheractivityfeedBloc
    extends Bloc<TeacheractivityfeedEvent, TeacheractivityfeedState> {
  final TeacherRepository _teacherRepository;

  //    ResetPasswordBloc({required authenticationRepository}) : _authenticationRepository = authenticationRepository,
  // super(ResetPasswordInitial());

  //  TeacherattendanceBloc({required TeacherRepository teacherRepository}) :assert(teacherRepository != null),
  // _teacherRepository = teacherRepository, super(TeacherattendanceInitial());

  // @override
  // Stream<Transition<TeacheractivityfeedEvent, TeacheractivityfeedState>>
  //     transformEvents(events, transitionFn)  {
  //   return events.switchMap(transitionFn);
  // }

  // @override
  // Stream<TeacheractivityfeedState> mapEventToState(
  //   TeacheractivityfeedEvent event,
  // ) async* {
  //   // TODO: implement mapEventToState

  //   if (event is TeacheractivityfeedEventInit) {
  //     print('page has loaded');
  //   }

  //   if (event is SearchFeed) {
  //     print('reached bloc and now printing search keyword');
  //     print(event.searchKeywords);
  //     // print('the class id is: ');
  //     // print(event.classId);
  //     yield TeacheractivityfeedLoading();
  //     var response = await _teacherRepository.searchFeeds(event.searchKeywords);
  //     //  searchGuestStudents(event.searchKeywords);
  //     //fetch the student list for the class again
  //     if (response['status'] == "failed") {
  //       // yield TeacherhomeloadingError(response['message']);
  //       // yield TeacherattendanceclassError(response['message']);
  //       yield TeacheractivityfeedLoadingError(response['message']);
  //     } else {
  //       List<dynamic> feedListPre = response['message'].toList();

  //       print('printing feed list');
  //       print(feedListPre);

  //       List<dynamic> feedList =
  //           feedListPre.map((data) => Child.fromJson(data)).toList();

  //       print('list of json is converted to list of objects here');
  //       print(feedList);

  //       // List<Map<int,dynamic>> studentsSelectedList = [];

  //       // List<bool> studentsSelectedList = [];
  //       // studentList.asMap().forEach((i,element) {
  //       //   studentsSelectedList.add(false);
  //       // });
  //       yield TeacheractivityfeedLoaded(feedList);
  //     }
  //   }

  //   if (event is TeacheractivityfeedLoading) {}
  // }

  TeacheractivityfeedBloc({required teacherRepository})
      : _teacherRepository = teacherRepository,
        super(TeacheractivityfeedInitial()) {
    // on<TeacheractivityfeedEvent>((event, emit) => {
    //   // TODO: implement event handler
    //   print(' &&&&&&&&&&&&&&&& this is executed')
    // });

    // on<TeacheractivityfeedEventInit>((event, emit) => { emit(TeacheractivityfeedInitial()) });
    on<SearchFeed>((event, emit) => _searchFeed(emit, event.searchKeywords));

    on<TeacheractivityfeedEventInit>((event, emit) => _loadActivityFeed(emit));

    on<CreateFeedImageReadyevent>(
        (event, emit) => _imageSelected(emit, event.images, event.imagePaths));

    on<TeacheractivityfeedDeleteFeed>(
        (event, emit) => _deleteFeed(emit, event.feedId));
    // on<CreateFeedClassReadyEvent>((event,emit) => _classSelected(emit, event.images, event.imagePaths, event.grade));
  }

  Future<void> _searchFeed(
      Emitter<TeacheractivityfeedState> emit, String searchKeywords) async {
    //  print('the keyword is');
    //  print(keyword);
    //  print('the class id to avoid is');
    //  print(classId);
    //  print('testing');
    emit(TeacheractivityfeedLoading());
    var response = await _teacherRepository.searchFeeds(searchKeywords);
    if (response['status'] == 'failed') {
      emit(TeacheractivityfeedLoadingError(response['message']));
    } else {
      List<dynamic> feedListPre = response['message'].toList();
      emit(TeacheractivityfeedLoaded(feedListPre));
    }
  }

  Future<void> _loadActivityFeed(Emitter<TeacheractivityfeedState> emit) async {
    emit(TeacheractivityfeedInitial());
    emit(TeacheractivityfeedLoading());

    var response = await _teacherRepository.getTeacherActivityFeed();

    if (response['status'] == "failed") {
      emit(TeacheractivityfeedLoadingError(response['message']));
    } else {
      // List<dynamic> livefeeds = response['message'].toList()!;      
      List<dynamic> livefeeds = response['message'] != null ? response['message'].toList()! : [];

      emit(TeacheractivityfeedLoaded(livefeeds));
    }
  }

  Future<void> _deleteFeed(
      Emitter<TeacheractivityfeedState> emit, feedId) async {
    var response = await _teacherRepository.deleteFeed(feedId);

    if (response['status'] == "failed") {
      emit(TeacheractivityfeedDeleteFailed(response['message']));
    } else {
      emit(TeacheractivityfeedDeleteSuccessful());
    }
  }

  Future<void> _imageSelected(Emitter<TeacheractivityfeedState> emit,
      List<String> imageList, List<String> imagePaths) async {
    // print('reached blocs _imageSelected function');

    // imageList.forEach((imageString){
    //   print('the image in base64 encoded string is: ');
    //   print(imageString);
    // });

    //proceed to second step
    // - get the teacher's class list
    // emit(TeacheractivityfeedSelectClass());
    // emit(TeacheractivityfeedSelectClass());
    emit(TeacheractivityfeedLoading());

    var response = await _teacherRepository.getTeacherClasses();
    // print('executing get teacher class list function');
    // print(response);

    if (response['status'] == "failed") {
      // yield TeacherhomeloadingError(response['message']);
      emit(TeacheractivityfeedSelectClassError(response['message']));
    } else {
      // print('printing from success condition');
      // print(response['message']);
      List<dynamic> classListFinal = [];

      List<dynamic> classListPre = response['message'].toList();

      // print('printing class list');
      // print(classListPre);

      List<dynamic> classList =
          classListPre.map((data) => Class.fromJson(data)).toList();

      // print('list of json is converted to list of objects here');
      // print(classList);

      // yield(ClassesLoaded(classList));

      emit(TeacheractivityfeedSelectClassLoaded(
          classList, imageList, imagePaths));
    }

    // emit(TeacheractivityfeedSelectClass(imageList));
  }

  // Future<void> _classSelected(Emitter<TeacheractivityfeedState> emit, List<String> imageList, List<String> imagePaths, Class grade) async{
  //     print('the class is selected _classSelected event is triggered!');

  //     emit(TeacheractivityfeedSelectClassStudents());

  //     emit(TeacheractivityfeedSelectClassStudentsLoaded(imageList,imagePaths,grade.students!));
  // }

}
