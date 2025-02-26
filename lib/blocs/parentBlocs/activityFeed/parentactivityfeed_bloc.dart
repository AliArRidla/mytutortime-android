import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentactivityfeed_event.dart';
part 'parentactivityfeed_state.dart';

class ParentactivityfeedBloc
    extends Bloc<ParentactivityfeedEvent, ParentactivityfeedState> {
  final ParentRepository _parentRepository;
  ParentactivityfeedBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParentactivityfeedInitial()) {
    // on<ParentactivityfeedEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    on<InitialEvent>((event, emit) => _loadfeeds(emit));
  }

  Future<void> _loadfeeds(Emitter<ParentactivityfeedState> emit) async {
    emit(ParentactivityfeedLoading());

    Future.delayed(Duration(seconds: 60));
    var response = await _parentRepository.getActivityFeed();

    // print('parent activity feed');
    // print(response);
    if (response['status'] == "failed") {
      emit(ParentactivityfeedLoadingFailed(response['message']));
    } else {
      List<dynamic> dataList = response['data'].toList();
      emit(ParentactivityfeedLoaded(dataList));
    }
  }
}
