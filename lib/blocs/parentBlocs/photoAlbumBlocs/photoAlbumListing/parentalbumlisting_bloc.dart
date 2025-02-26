import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:intl/intl.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentalbumlisting_event.dart';
part 'parentalbumlisting_state.dart';

class ParentalbumlistingBloc
    extends Bloc<ParentalbumlistingEvent, ParentalbumlistingState> {
  final ParentRepository _parentRepository;

  // default
  int currentPage = 1;
  final int perPage = 7;

  ParentalbumlistingBloc({required ParentRepository parentRepository})
      : _parentRepository = parentRepository,
        super(ParentalbumlistingInitial()) {
    // on<ParentalbumlistingEvent>((event, emit) {
    //   // TODO: implement event handler
    // });

    // on<ParentalbumlistingInit>((event, emit) => _getParentAlbums(emit));

    // handle default
    on<ParentalbumlistingInit>(_onInit);
    // on<ParentalbumlistingFetchMore>(_onFetchMore);
    on<ParentalbumlistingFetchPage>(_onFetchPage);

  }


  Future<void> _onInit(ParentalbumlistingInit event, Emitter<ParentalbumlistingState> emit) async {
    currentPage = 1;
    await _getParentAlbums(emit, page: currentPage, perPage: perPage, isInitialLoad: true);
  }

  // Future<void> _onFetchMore(ParentalbumlistingFetchMore event, Emitter<ParentalbumlistingState> emit) async {
  //   if (state is ParentalbumlistingLoaded) {
  //     final currentState = state as ParentalbumlistingLoaded;
  //     if (currentState.hasReachedMax) return;

  //     currentPage += 1;
  //     await _getParentAlbums(emit, page: currentPage, perPage: perPage, isInitialLoad: false);
  //   }
  // }

  Future<void> _onFetchPage(ParentalbumlistingFetchPage event, Emitter<ParentalbumlistingState> emit) async {
  currentPage = event.page;
  await _getParentAlbums(emit, page: currentPage, perPage: perPage, isInitialLoad: false);
}


  Future<void> _getParentAlbums(Emitter<ParentalbumlistingState> emit, {required int page, required int perPage, required bool isInitialLoad}) async {
    emit(ParentalbumlistingLoading());
    var response = await _parentRepository.getPhotoAlbums(page, perPage);
    if (response['status'] == "failed") {
      emit(ParentalbumlistingLoadingError(response['message']));
    } else {
      List<dynamic> dataRaw = response['data']['albums']['data'].toList();
      List<dynamic> data1 = [];
      List<dynamic> data2 = [];

      int currentPagesApi = response['data']['albums']['current_page'];
      int totalPages = response['data']['total_pages'];
      // print(totalPages);

      dataRaw.asMap().forEach((k, album) {
        var parseDate = new DateFormat("yyyy-MM-dd'T'HH:mm:ss.SSS'Z'")
            .parse(album['created_at']);
        var inputDate = DateTime.parse(parseDate.toString());
        var outputFormat = DateFormat('d MMM y');
        var outputDate = outputFormat.format(inputDate);
        

        Map<dynamic, dynamic> newAlbum = album;
        newAlbum['newDate'] = outputDate;

        if (k == 0) {
          data1.add(newAlbum);
        } else {
          data2.add(newAlbum);
        }

        // print('new date if this album is: ');
        // print(newAlbum['newDate']);
      });

      final currentState = state;
      if (currentState is ParentalbumlistingLoaded && !isInitialLoad) {
        data1 = currentState.albumList1 + data1;
        data2 = currentState.albumList2 + data2;
      }
      emit(ParentalbumlistingLoaded(data1, data2, dataRaw.length < perPage, totalPages, currentPagesApi));
      // emit(ParentalbumlistingLoaded(dataRaw));
    }
  }
}
