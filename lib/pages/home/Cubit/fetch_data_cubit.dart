import 'package:bloc/bloc.dart';
import 'package:finance/pages/Models/finance_model.dart';
import 'package:hive/hive.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'fetch_data_state.dart';

class FetchDataCubit extends Cubit<FetchDataState> {
  FetchDataCubit() : super(FetchDataInitial());
  List<FinanceModel> financeList = [];
  List<FinanceModel> todayfinanceList = [];
  List<FinanceModel> dateFinanceList = [];
  double Sum = 0.0;
  double TodaySum = 0.0;
  DateTime sel = DateTime.now();
  fetchData()  {
    emit(FetchDataLoading());
    try {
      financeList =  Hive.box<FinanceModel>("financeBox").values.toList();

       todayfinanceList = financeList
        .where(
          (element) =>
              DateFormat.yMMMEd().format(element.date!) ==
              DateFormat.yMMMEd().format( DateTime.now()),
        )
        .toList();
      FatchDateData();
      Sum = 0.0; // Reset Sum before calculating
      for (var finance in financeList) {
        Sum += finance.financeValue ?? 0.0;
      }
      TodaySum = 0.0; // Reset TodaySum before calculating
      for (var finance in todayfinanceList) {
        TodaySum += finance.financeValue ?? 0.0;
      }
      if (financeList.isNotEmpty) {
        emit(FetchDataSuccess());
      } else {
        emit(FetchDataFailure("No data found"));
      }
    } catch (e) {
      // TODO
      emit(FetchDataFailure("Error fetching data: ${e.toString()}"));
    }
    
  }

  FatchDateData({DateTime? datetime})  {
    dateFinanceList = financeList
        .where(
          (element) =>
              DateFormat.yMMMEd().format(element.date!) ==
              DateFormat.yMMMEd().format(datetime ?? DateTime.now()),
        )
        .toList();
      
  } 
}
