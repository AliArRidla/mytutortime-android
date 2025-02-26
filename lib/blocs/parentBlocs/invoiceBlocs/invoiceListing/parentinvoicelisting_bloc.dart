import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/repositories/parent_repository.dart';

part 'parentinvoicelisting_event.dart';
part 'parentinvoicelisting_state.dart';

class ParentinvoicelistingBloc extends Bloc<ParentinvoicelistingEvent, ParentinvoicelistingState> {
  final ParentRepository _parentRepository;
  
  ParentinvoicelistingBloc({required parentRepository}) : _parentRepository = parentRepository, super(ParentinvoicelistingInitial()) {
    on<ParentinvoicelistingEvent>((event, emit) {
      // TODO: implement event handler

    });

    on<ParentinvoicelistingInitialEvent>((event,emit) => _loadInvoices(emit));
  }


  Future<void> _loadInvoices(Emitter<ParentinvoicelistingState> emit) async {

    emit(ParentinvoicelistingLoading());
    // print('load invoices function has been called');

    var response = await _parentRepository.getInvoices();
    
      if (response['status'] == "failed") {
      // emit(ParenteventlistingLoadingError(response['message']));
        // print('there is an error in loading invoices data');
        emit(ParentinvoicelistingLoadingError(response['message']));
      }else{

        // print('invoices data is received');

        // print(response['data']);

        List<dynamic> invoiceList = [];

        if(response['data'] != null){
          invoiceList = response['data'].toList();        
        }

        emit(ParentinvoicelistingLoaded(invoiceList));

        
      }

  }
}
