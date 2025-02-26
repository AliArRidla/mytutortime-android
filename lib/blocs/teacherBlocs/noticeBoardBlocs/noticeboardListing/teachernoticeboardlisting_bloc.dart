import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'teachernoticeboardlisting_event.dart';
part 'teachernoticeboardlisting_state.dart';

class TeachernoticeboardlistingBloc extends Bloc<TeachernoticeboardlistingEvent, TeachernoticeboardlistingState> {
  final TeacherRepository _teacherRepository;

  TeachernoticeboardlistingBloc({required teacherRepository})
      : _teacherRepository = teacherRepository,
        super(TeachernoticeboardlistingInitial()) {
    // on<TeachernoticeboardlistingEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    on<TeachernoticeboardlistingInitialEvent>((event, emit) => _loadNotices(emit));

    on<TeachernoticeboardlistingLoadingMoreEvent>((event, emit) => _loadMore(emit, event.dataType, event.lastItemId));
    // emit(TeachernoticeboardlistingLoadMore(event.dataType)));
  }

  Future<void> _loadNotices(Emitter<TeachernoticeboardlistingState> emit) async {
    emit(TeachernoticeboardlistingLoading()); 
    // print('_loadNotices function called!');

    var response = await _teacherRepository.getNotices();

    if (response['status'] == "failed") {
      emit(TeachernoticeboardlistingLoadingError(response['message']));
    } else {
      // print('printing from success condition');
      // print(response['message']);
      // List<dynamic> classListFinal = [];

      List<dynamic> teacherData = response['data'] != null ? response['data'].toList() : [];
      // List<dynamic> OthersData = response['data']['otherNotices'].toList();

      // print('teacher data');

      // print(teacherData);

      // print('others data');

      // print(OthersData);
      // print('printing class list');
      // print(classListPre);

      // List<dynamic> classList = classListPre.map((data) => Class.fromJson(data)).toList();

      // print('list of json is converted to list of objects here');
      // print(classList);

      emit(TeachernoticeboardlistingLoaded(teacherData));
      // yield(ClassesLoaded(classList));
    }
  }

  Future<void> _loadMore(Emitter<TeachernoticeboardlistingState> emit, dataType, lastItemId) async {
    emit(TeachernoticeboardlistingRefreshState());
    // print('calling bloc function _loadMore ....loading more data');

    var response = await _teacherRepository.getNotices();

    if (response['status'] == "failed") {
      emit(TeachernoticeboardlistingLoadingError(response['message']));
    } else {
      // print('printing from success condition');
      // print(response['message']);
      // List<dynamic> classListFinal = [];

      // print('teacher data');

      // print(teacherData);

      // print('others data');

      // print(OthersData);
      // print('printing class list');
      // print(classListPre);

      // List<dynamic> classList = classListPre.map((data) => Class.fromJson(data)).toList();

      // print('list of json is converted to list of objects here');
      // print(classList);
      if (dataType == "mydata") {
        List<dynamic> teacherData = response['data'].toList();

        // print('got more own data here: ');
        // print(teacherData);

        // print('got this many more data: ');
        // print(teacherData.length);

        emit(TeachernoticeboardlistingLoadedMore("mydata", teacherData, []));
      } else {
        List<dynamic> OthersData = response['data']['otherNotices'].toList();

        // print('got more others data here');
        // print(OthersData);

        // print('got this many more others data: ');
        // print(OthersData.length);
        emit(TeachernoticeboardlistingLoadedMore("others", [], OthersData));
      }
      // yield(ClassesLoaded(classList));
    }
  }
}
