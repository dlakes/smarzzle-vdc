import 'package:equatable/equatable.dart';

abstract class KycState extends Equatable {
  const KycState();
}

class KycInitialState extends KycState {
  @override
  List<Object?> get props => [];
}