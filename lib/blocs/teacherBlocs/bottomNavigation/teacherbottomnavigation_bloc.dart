import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'teacherbottomnavigation_event.dart';
part 'teacherbottomnavigation_state.dart'; 

class TeacherbottomnavigationBloc extends Bloc<TeacherbottomnavigationEvent, TeacherbottomnavigationState> {
  TeacherbottomnavigationBloc() : super(TeacherbottomnavigationInitial()) {
    on<TeacherbottomnavigationEvent>((event, emit) {
      // TODO: implement event handler
    });

    on<TeacherbottomnavigationTriggerShortcut>((event, emit) => _triggerShortcutKeys(emit, event.postType));

    // on<TeacherbottomnavigationCreateAlbum>((event, emit) => )

    on<TeacherbottomnavigationUpdateNotificationCount>((event, emit) => _updateNotificationsCount(emit, event.messengerCount));
  }

  Future<void> _triggerShortcutKeys(Emitter<TeacherbottomnavigationState> emit, postType) async {
    // print('_triggerShortcutKeys function is triggered');
    emit(TeacherbottomnavigationShortcutRefresh());

    if (postType == "feed") {
      emit(TeacherbottomnavigationCreateFeedTriggered());
    } else if (postType == "album") {
      emit(TeacherbottomnavigationCreateAlbumTriggered());
    } else {
      emit(TeacherbottomnavigationCreateNoticeTriggered());
    }
  }

  Future<void> _updateNotificationsCount(Emitter<TeacherbottomnavigationState> emit, count) async {
    emit(TeacherbottomnavigationUpdateNotificationsCount(count));
    emit(TeacherbottomnavigationRefreshState());
  }
}
