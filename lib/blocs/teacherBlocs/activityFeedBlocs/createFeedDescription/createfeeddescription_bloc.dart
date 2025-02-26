import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/teacher_repository.dart';

part 'createfeeddescription_event.dart';
part 'createfeeddescription_state.dart';

class CreatefeeddescriptionBloc extends Bloc<CreatefeeddescriptionEvent, CreatefeeddescriptionState> {
  final TeacherRepository _teacherRepository; 

  CreatefeeddescriptionBloc({required teacherRepository}) : _teacherRepository = teacherRepository,super(CreatefeeddescriptionInitial()) {
    // on<CreatefeeddescriptionEvent>((event, emit) {
    //   // TODO: implement event handler
    // });
    on<CreatefeeddescriptionEventInitial>((event,emit) =>  _loadTags(emit));

    on<CreatefeeddescriptionEventUpdateTags>((event,emit) => _tagsUpdated(emit, event.selectedTags));

    on<CreatefeeddescriptionEventPostFeed>((event,emit) => _postFeed(emit, event.selectedImages, event.description, event.selectedTags,event.selectedStudents, event.className));

  }
 

  Future<void> _loadTags(Emitter<CreatefeeddescriptionState> emit) async {
    // print('reached _loadTags function');
    emit(CreatefeeddescriptionTagsLoading());
    // await Future.delayed(Duration(seconds: 3));
    var response = await _teacherRepository.getFeedTags();

    if(response['status'] == "failed"){
      emit(CreatefeeddescriptionTagsLoadingFailed(response['message']));
    }else{
      List<dynamic> tagList = response['message'].toList();
      // print('here is the converted data');
      // print(tagList);
      emit(CreatefeeddescriptionTagsLoaded(tagList));
    }
  }

  Future<void> _tagsUpdated(Emitter<CreatefeeddescriptionState> emit, selectedTags) async {

    emit(CreatefeeddescriptionTagsUpdating());

    emit(CreatefeeddescriptionTagsUpdated(selectedTags));
  }


  Future<void> _postFeed(Emitter<CreatefeeddescriptionState> emit, selectedImages, description, selectedTags,selectedStudents, selectedClass) async{
    emit(CreatefeeddescriptionPostFeedLoading());

    // print('reached _postFeed function in the bloc');
    // print('the final selected images are: ');
    // print(selectedImages);

    // print('the final description is ');
    // print(description);

    // print('the slected tags');
    // print(selectedTags);

    // print('the selected students list ');
    // print(selectedStudents);

    var response = await _teacherRepository.postNewsFeed(selectedImages,description, selectedTags, selectedStudents, selectedClass); 

    if(response['status'] == "failed"){
      emit(CreatefeeddescriptionPostFeedfailed(response['message']));
    }else{
      emit(CreatefeeddescriptionPostFeedSuccessful());
    }

  }
}
