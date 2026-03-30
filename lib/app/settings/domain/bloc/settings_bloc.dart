import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:equatable/equatable.dart';

import 'package:smarzzle_app/app/settings/presentation/personal_info.dart';
import 'package:smarzzle_app/app/settings/presentation/security_settings.dart';
import 'package:smarzzle_app/services/logger_service.dart';

part 'settings_event.dart';
part 'settings_state.dart';

class SettingsBloc extends Bloc<SettingsEvent, SettingsState> {
  SettingsBloc() : super(SettingsInitial()) {
    // Register event handlers
    on<LoadPersonalInfoEvent>(_personalState);
  }

  void _personalState(LoadPersonalInfoEvent event, Emitter<SettingsState> emit) async {
    try {
      // Perform any async operation here (e.g., API call)
      log.d("@@@@@@@@@@@@@@ getting here @@@@@@@@@@@@@@");
      log.d(event.newValue);

      // Yield a new state based on the operation's result
      emit(LoadPersonalInfoState(event.newValue));

      navidateSettings(event.newValue);


    } catch (e) {
      // Handle errors
      emit(LoadPersonalInfoState('Failed to load personal info: $e'));
    }
  }
}

void navidateSettings(String value) {

  if(value == "My Accounts") {
      Get.to(() => PersonalInfo());
  }
  else if(value == "Security Settings") {
    Get.to(() => SecuritySetting());
  }

  else{

  }
  
}