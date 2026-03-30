part of 'settings_bloc.dart';

//abstract class SettingsEvent {}

abstract class SettingsEvent extends Equatable {
  const SettingsEvent();

  @override
  List<Object> get props => [];
}

class LoadPersonalInfoEvent extends SettingsEvent {
  final newValue;
  LoadPersonalInfoEvent(this.newValue);
}

class UpdateBoolean extends SettingsEvent {
  final bool newValue;

  UpdateBoolean(this.newValue);
}
