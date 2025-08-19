part of 'add_data_cubit.dart';

@immutable
abstract class AddDataState {}

class AddDataInitial extends AddDataState {}
class AddDataLoading extends AddDataState {}
class AddDataSuccess extends AddDataState {}
class AddDataFailure extends AddDataState {
  final String error;

  AddDataFailure(this.error);
 
}
