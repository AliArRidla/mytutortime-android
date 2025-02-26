import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/blocs/teacherCheckin/teachercheckin_bloc.dart';

part 'parentattendancetemperature_event.dart';
part 'parentattendancetemperature_state.dart';

class ParentattendancetemperatureBloc extends Bloc<ParentattendancetemperatureEvent, ParentattendancetemperatureState> {
  ParentattendancetemperatureBloc() : super(ParentattendancetemperatureInitial()) {
    on<ParentattendancetemperatureEvent>((event, emit) {
      // TODO: implement event handler
    });
    // on<UnSelectStudent>((event,emit) => _unSelectStudent(emit,event.selectedStudents,event.id, event.status));
    on<EnableOptionButtons>((event,emit) =>  _enableOptionsButtons(emit));
    on<DisableOptionButtons>((event,emit) =>  _disableOptionsButtons(emit));
  }

   Future<void> _enableOptionsButtons(Emitter<ParentattendancetemperatureState> emit) async{
     emit(EnableButtonOptions());
   }

   Future<void> _disableOptionsButtons(Emitter<ParentattendancetemperatureState> emit) async{
     emit(DisableButtonOptions());
   }

}
