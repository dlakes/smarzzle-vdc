import 'package:equatable/equatable.dart';

abstract class CardState extends Equatable {
  const CardState();
}

class CardInitialState extends CardState {
  @override
  List<Object?> get props => [];
}

class ViewCardState extends CardState {
  @override
  List<Object?> get props => [];
}

class CardDetailsState extends CardState {
  final String name;
  final String pan;
  final String cvv;
  final String month;
  final String? year;
  final String? message;

  const CardDetailsState({
    required this.name,
    required this.pan,
    required this.cvv,
    required this.month,
    this.year,
    this.message
  });
  @override
  List<Object?> get props => [message];
}