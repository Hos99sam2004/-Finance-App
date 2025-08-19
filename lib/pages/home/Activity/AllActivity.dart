import 'package:finance/colors.dart';
import 'package:finance/pages/Models/finance_model.dart';
import 'package:finance/pages/home/Cubit/fetch_data_cubit.dart';
import 'package:finance/pages/home/Plus_Page/plus_Page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:table_calendar/table_calendar.dart';

class allActivity extends StatefulWidget {
  const allActivity({super.key});

  @override
  State<allActivity> createState() => _allActivityState();
}

class _allActivityState extends State<allActivity> {
  CalendarFormat calendarFormat = CalendarFormat.week;
  DateTime myselectedDay = DateTime.now();
  DateTime MyfocusedDay = DateTime.now();
  @override
  void initState() {
    super.initState();

    BlocProvider.of<FetchDataCubit>(context).FatchDateData(
      datetime: myselectedDay,
    );

  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("All Activity"),

      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: BlocBuilder<FetchDataCubit, FetchDataState>(
          builder: (context, state) {
            if (state is FetchDataLoading) {
              return const Center(child: CircularProgressIndicator());
            } else {
              return Column(
                children: [
                  TableCalendar(
                    firstDay: DateTime(2023),
                    lastDay: DateTime.now(),
                    focusedDay: MyfocusedDay,
                    calendarFormat: calendarFormat,
                    currentDay: myselectedDay,
                    onFormatChanged: (format) {
                      setState(() {
                        calendarFormat = format;
                      });
                    },
                    calendarStyle: CalendarStyle(
                      todayDecoration: BoxDecoration(
                        color: Colors.black,
                        shape: BoxShape.circle,
                      ),
                      selectedDecoration: BoxDecoration(
                        color: Colors.red,
                        shape: BoxShape.circle,
                      ),
                    ),
                    onDaySelected: (selectedDay, focusedDay) {
                      setState(() {
                        myselectedDay = selectedDay;
                        MyfocusedDay = focusedDay;
                        BlocProvider.of<FetchDataCubit>(context).sel =
                            selectedDay;
                      });
                      BlocProvider.of<FetchDataCubit>(
                        context,
                      ).FatchDateData(datetime: myselectedDay);
                   
                    },
                  ),
                  SizedBox(height: 20),
                  Expanded(
                    child: ListView.builder(
                      itemCount: BlocProvider.of<FetchDataCubit>(
                        context,
                      ).dateFinanceList.length,
                      itemBuilder: (context, index) {
                        List<FinanceModel> myList =
                            BlocProvider.of<FetchDataCubit>(
                              context,
                            ).dateFinanceList;
                        return Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Dismissible(
                            background: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(13),
                                color: kSeconderyGreen,
                              ),
                              alignment: Alignment.centerLeft,
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                Icons.edit,
                                color: kPrimaryGreen,
                                size: 35,
                              ),
                            ),
                            secondaryBackground: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(13),
                                color: kSeconderyRed,
                              ),
                              alignment: Alignment.centerRight,
                              padding: EdgeInsets.symmetric(horizontal: 20),
                              child: Icon(
                                Icons.delete,
                                color: kPrimaryRed,
                                size: 35,
                              ),
                            ),
                            key: UniqueKey(),
                            onDismissed: (direction) {
                              if (direction == DismissDirection.endToStart) {
                                myList[index].delete();
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      "${myList[index].details} deleted",
                                    ),
                                  ),
                                );
                                BlocProvider.of<FetchDataCubit>(
                                  context,
                                ).fetchData();
                              } else if (direction ==
                                  DismissDirection.startToEnd) {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => AddPage(
                                      isplus: myList[index].financeValue! > 0
                                          ? true
                                          : false,
                                      financeModel: myList[index],
                                    ),
                                  ),
                                );
                              }
                            },
                            child: ListTile(
                              leading: CircleAvatar(
                                radius: 30,
                                backgroundColor: myList[index].financeValue! > 0
                                    ? kSeconderyGreen
                                    : kSeconderyRed,
                              ),
                              title: Text("${myList[index].details}"),
                              subtitle: Text(
                                DateFormat.yMMMEd().format(myList[index].date!),
                              ),
                              isThreeLine: true,
                              trailing: Text(
                                myList[index].financeValue.toString(),
                                style: TextStyle(
                                  fontSize: 16,
                                  color: myList[index].financeValue! > 0
                                      ? kPrimaryGreen
                                      : kPrimaryRed,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            }
          },
        ),
      ),
    );
  }
}
