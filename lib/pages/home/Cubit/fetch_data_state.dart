part of 'fetch_data_cubit.dart';

@immutable
abstract class FetchDataState {}

class FetchDataInitial extends FetchDataState {}

class FetchDataLoading extends FetchDataState {}

class FetchDataSuccess extends FetchDataState {}

class FetchDataFailure extends FetchDataState {
  final String error;

  FetchDataFailure(this.error);
}

