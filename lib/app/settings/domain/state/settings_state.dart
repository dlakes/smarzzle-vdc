import 'package:equatable/equatable.dart';

abstract class SettingsState extends Equatable {
  const SettingsState();
}

class SettingsInitialState extends SettingsState {
  @override
  List<Object?> get props => [];
}

class PasswordLoadingState extends SettingsState {
  @override
  List<Object?> get props => [];
}

class PinLoadingState extends SettingsState {
  @override
  List<Object?> get props => [];
}