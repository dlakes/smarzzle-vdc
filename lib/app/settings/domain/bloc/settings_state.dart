part of 'settings_bloc.dart'; // Change to use part instead of part of

abstract class SettingsState extends Equatable {
  const SettingsState();

  @override
  List<Object> get props => [];
}

class SettingsValue extends SettingsState {
  final int value;

  SettingsValue(this.value);

  @override
  List<Object> get props => [value];
}

class BooleanValue extends SettingsState {
  final bool value;

  BooleanValue(this.value);

  @override
  List<Object> get props => [value];
}

class SettingsInitial extends SettingsState {
  const SettingsInitial();

  @override
  List<Object> get props => [];
}

class DataLoaded extends SettingsState {
  final dynamic data;

  DataLoaded(this.data);

  @override
  List<Object> get props => [data];
}

class DataLoadFailed extends SettingsState {
  final String message;

  DataLoadFailed(this.message);

  @override
  List<Object> get props => [message];
}

class LoadPersonalInfoState extends SettingsState {
  final String message;

  LoadPersonalInfoState(this.message);

  @override
  List<Object> get props => [message];
}
