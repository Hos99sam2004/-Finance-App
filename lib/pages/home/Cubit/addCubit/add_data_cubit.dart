import 'package:bloc/bloc.dart';
import 'package:finance/pages/Models/finance_model.dart';
import 'package:hive/hive.dart';
import 'package:meta/meta.dart';

part 'add_data_state.dart';

class AddDataCubit extends Cubit<AddDataState> {
  AddDataCubit() : super(AddDataInitial());
  
  addData(FinanceModel financeModel) async {
    emit(AddDataLoading());
    try {
      // Simulate adding data
      // This is where you would add your data logic
     await Hive.box<FinanceModel>("financeBox").add(financeModel);
      emit(AddDataSuccess());
    } catch (e) {
      emit(AddDataFailure("Failed to add data: $e"));
    }
  }
}
