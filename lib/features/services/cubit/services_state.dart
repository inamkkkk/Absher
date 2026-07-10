import 'package:equatable/equatable.dart';

abstract class ServicesState extends Equatable {
  const ServicesState();

  @override
  List<Object?> get props => [];
}

class ServicesInitial extends ServicesState {}

class ServicesLoading extends ServicesState {}

class ServicesLoaded extends ServicesState {
  final List<String> myServicesList;
  final List<String> otherServicesList;
  const ServicesLoaded(this.myServicesList, this.otherServicesList);

  @override
  List<Object?> get props => [myServicesList, otherServicesList];
}
