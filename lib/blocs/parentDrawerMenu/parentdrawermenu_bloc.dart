import 'dart:convert';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:mytutortime/models/child.dart';
import 'package:mytutortime/models/user.dart';
import 'package:mytutortime/repositories/authentication_repository.dart';
import 'package:easy_localization/easy_localization.dart';


part 'parentdrawermenu_event.dart';
part 'parentdrawermenu_state.dart';

class ParentdrawermenuBloc extends Bloc<ParentdrawermenuEvent, ParentdrawermenuState> {

  final AuthenticationRepository _authenticationRepository;
  
  ParentdrawermenuBloc({required authenticationRepository}) : _authenticationRepository = authenticationRepository, super(ParentdrawermenuInitial()) {

    on<Initial>((event,emit) => _loadChildrenData(emit));
  }




  Future<void> _loadChildrenData(Emitter<ParentdrawermenuState> emit) async{

      // print('working _loadchildrenData');

       var data = await _authenticationRepository.checkIfUserLoggedIn();

          if(data != null){
          // print('data is not null');
          // print(data);
          // print('the email is....');
          var decodedUser = jsonDecode(data);
          // print(thedata['email']);

          // User userObject = User.fromJson(data);
          User userObject = new User(
            id: decodedUser['id'], 
            roleId: decodedUser['roleId'],
            accessToken:decodedUser['accessToken'], 
            fcmToken:decodedUser['fcmToken'], 
            email:decodedUser['email'], 
            firstName: decodedUser['firstName'],
            lastName: decodedUser['lastName'],  
            contactNo: decodedUser['contactNo'],
            address: decodedUser['address'],
            accNos: decodedUser['accNos'],
            schoolIds: decodedUser['schoolIds'],
            children: decodedUser['children']
            );
          // print('the user role is ');
          // print(userObject.roleId);

          String kidsString = '';
          List<Child> children = [];

          if(userObject.roleId != 3){ //not teacher

            List<dynamic> kids = [];

            if(decodedUser['children'] != null){
              // print('parent has at least one kid!!!!');
              decodedUser['children'].forEach((kid) => children.add(Child.fromJson(kid)));

              emit(ParentdraweChildrenLoaded(children));
            }

            // yield AccountsettingsParent(user: userObject, childrenNames: kidsString);
            // yield AccountsettingsLoaded(user: userObject, childrenNames: kidsString);
          }else{
            // yield AccountsettingsLoaded(user: userObject, childrenNames: kidsString);
            // print('something went wrong');
            // emit ParentdrawerLoadChildrenFailed('drawer_menu_errors.loading_children_failed'.tr());
            emit(ParentdrawerLoadChildrenFailed('drawer_menu_errors.loading_children_failed'.tr()));
          }
        // print('user data is not empty');
      }else{

        // print('parentdrawermenu_bloc: data is null!');
        // yield ParentdrawerLoadChildrenFailed('drawer_menu_errors.loading_children_failed'.tr());
        emit(ParentdrawerLoadChildrenFailed('drawer_menu_errors.loading_children_failed'.tr()));

      }
  }
  

}
