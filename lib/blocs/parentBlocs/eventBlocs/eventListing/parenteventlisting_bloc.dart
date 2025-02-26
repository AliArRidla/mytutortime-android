import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parenteventlisting_event.dart';
part 'parenteventlisting_state.dart';

class ParenteventlistingBloc
    extends Bloc<ParenteventlistingEvent, ParenteventlistingState> {
  final ParentRepository _parentRepository;

  ParenteventlistingBloc({required parentRepository})
      : _parentRepository = parentRepository,
        super(ParenteventlistingInitial()) {
    on<ParenteventlistingEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<ParenteventlistingInitEvent>((event, emit) => _loadEvents(emit));
  }

  Future<void> _loadEvents(Emitter<ParenteventlistingState> emit) async {
    // print('calling _loadEvents');

    emit(ParenteventlistingLoading());

    var response = await _parentRepository.getEvents();

    if (response['status'] == "failed") {
      emit(ParenteventlistingLoadingError(response['message']));
    } else {
      List<dynamic> eventList = [];
      List<dynamic> bookedEventList = [];
      if (response['data']['event_list'] != null) {
        eventList = response['data']['event_list'].toList();
      }

      if (response['data']['booked_event_list'] != null) {
        bookedEventList = response['data']['booked_event_list'];
        // print("apaaaaa");
        // print(bookedEventList);
      }

      emit(ParenteventlistingLoaded(eventList, bookedEventList));
    }
  }
}
