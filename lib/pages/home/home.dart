import 'package:finance/colors.dart';
import 'package:finance/pages/Models/finance_model.dart';
import 'package:finance/pages/SplashOnboarding/onboarding.dart';
// import 'package:finance/pages/Models/finance_model.dart';
import 'package:finance/pages/home/Activity/AllActivity.dart';
import 'package:finance/pages/home/Cubit/fetch_data_cubit.dart';
import 'package:finance/pages/home/Plus_Page/plus_Page.dart';
// import 'package:finance/pages/SplashOnboarding/onboarding.dart';
import 'package:finance/pages/home/Widgets/Rows.dart';
// import 'package:finance/pages/home/Widgets/plus_minus_done_';
import 'package:finance/pages/home/Widgets/plus_minus_done_cancel.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:intl/intl.dart';

class FHome extends StatefulWidget {
  const FHome({super.key});

  @override
  State<FHome> createState() => _FHomeState();
}

class _FHomeState extends State<FHome> {
  @override
  void initState() {
    super.initState();

    BlocProvider.of<FetchDataCubit>(context).fetchData();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: Hive.box("darkModeBox").listenable(),
      builder: (BuildContext context, box, Widget? child) {
        var darkMode = box.get("darkMode", defaultValue: false);

        return Scaffold(
          drawer: Drawer(
            child: Column(
              children: [
                Text('Finance App', style: TextStyle(fontSize: 24)),
                SizedBox(height: 10),
                SvgPicture.asset('asset/logos.svg', width: 100, height: 100),
                Text('Hossam Nasr', style: TextStyle(fontSize: 18)),
                Expanded(
                  child: ListView(
                    children: [
                      Divider(thickness: 3, color: kPrimaryGreen),
                      ListTile(
                        leading: Icon(Icons.brightness_4_outlined),
                        title: Text('Dark Mode'),
                        trailing: Switch(
                          value: darkMode,
                          onChanged: (value) {
                            box.put("darkMode", !darkMode);
                          },
                        ),
                      ),

                      Divider(thickness: 3, color: kPrimaryGreen),
                      ListTile(
                        leading: Icon(Icons.home),
                        title: Text('Home'),
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      Divider(thickness: 3, color: kPrimaryGreen),
                      ListTile(
                        leading: Icon(Icons.event_available_outlined),
                        title: Text('All Activity'),
                        trailing: Icon(Icons.local_activity),
                        onTap: () {
                          Navigator.pop(context);
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const allActivity(),
                            ),
                          );
                        },
                      ),
                      Divider(thickness: 3, color: kPrimaryGreen),
                      ListTile(
                        leading: Icon(Icons.on_device_training),
                        title: Text('Onboarding'),
                        trailing: Icon(Icons.settings_backup_restore),
                        onTap: () {
                          Hive.box("darkModeBox").put("onboardingDone", false);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Onboarding(),
                            ),
                          );
                        },
                      ),
                      Divider(thickness: 3, color: kPrimaryGreen),
                      ListTile(
                        leading: Icon(Icons.drafts),
                        title: Text('Close Drawer'),
                        trailing: Icon(Icons.cancel_outlined),
                        onTap: () {
                          Navigator.pop(context);
                        },
                      ),
                      Divider(thickness: 3, color: kPrimaryGreen),
                    ],
                  ),
                ),

                ListTile(
                  leading: Icon(Icons.cruelty_free_outlined),
                  title: Text('Exit'),
                  trailing: Icon(Icons.exit_to_app_outlined),
                  onTap: () {
                    SystemNavigator.pop();
                  },
                ),
              ],
            ),
          ),
          appBar: AppBar(
            title: const Text("Welcome, Hossam "),
            actions: [
              IconButton(
                onPressed: () {
                  box.put("darkMode", !darkMode);
                },
                icon: Icon(
                  darkMode
                      ? Icons.dark_mode_outlined
                      : Icons.light_mode_outlined,
                  size: 35,
                ),
              ),
            ],
          ),
          body: BlocBuilder<FetchDataCubit, FetchDataState>(
            builder: (context, state) {
              if (state is FetchDataLoading) {
                return const Center(child: CircularProgressIndicator());
              } else {
                return Padding(
                  padding: const EdgeInsets.all(12.0),
                  child: Column(
                    children: [
                      Rows(
                        title: "My Balance",
                        value: NumberFormat.compactCurrency(
                          decimalDigits: 2,
                          symbol: ' \$ ',
                        ).format(BlocProvider.of<FetchDataCubit>(context).Sum),
                        borderRadius1: BorderRadius.only(
                          topLeft: Radius.circular(10),
                        ),
                        borderRadius2: BorderRadius.only(
                          topRight: Radius.circular(10),
                        ),
                        color: kSeconderyPurple,
                      ),
                      SizedBox(height: 12),
                      Rows(
                        title: "Today Balance",
                        value: BlocProvider.of<FetchDataCubit>(
                          context,
                        ).TodaySum.round().toString(),
                        borderRadius1: BorderRadius.only(
                          bottomLeft: Radius.circular(10),
                        ),
                        borderRadius2: BorderRadius.only(
                          bottomRight: Radius.circular(10),
                        ),
                        color: kSeconderyRed,
                      ),
                      SizedBox(height: 10),
                      Plus_minus(
                        title1: "Plus",
                        title2: "Minus",
                        addIcon: Icons.add_rounded,
                        removeIcon: Icons.remove_rounded,
                        onTap1: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddPage(isplus: true),
                            ),
                          );
                        },
                        onTap2: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => AddPage(isplus: false),
                            ),
                          );
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          children: [
                            Text(
                              "Activity",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 25,
                              ),
                            ),
                            Spacer(),
                            GestureDetector(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const allActivity(),
                                  ),
                                );
                              },
                              child: Text(
                                "Sea All ",
                                style: TextStyle(
                                  fontWeight: FontWeight.bold,

                                  fontSize: 20,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(13),
                            color: darkMode
                                ? const Color.fromARGB(255, 30, 28, 28)
                                : Colors.white,
                          ),
                          child: ListView.builder(
                            itemCount: BlocProvider.of<FetchDataCubit>(
                              context,
                            ).todayfinanceList.length,
                            // itemCount: myList.length,
                            itemBuilder: (context, index) {
                              List<FinanceModel> myList =
                                  BlocProvider.of<FetchDataCubit>(
                                    context,
                                  ).todayfinanceList.reversed.toList();
                              if (context
                                  .read<FetchDataCubit>()
                                  .todayfinanceList
                                  .isEmpty) {
                                return Center(child: Text("No data available"));
                              } else {
                                return Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: Dismissible(
                                    background: Container(
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(13),
                                        color: kSeconderyGreen,
                                      ),
                                      alignment: Alignment.centerLeft,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                      ),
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
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 20,
                                      ),
                                      child: Icon(
                                        Icons.delete,
                                        color: kPrimaryRed,
                                        size: 35,
                                      ),
                                    ),
                                    key: UniqueKey(),
                                    onDismissed: (direction) {
                                      if (direction ==
                                          DismissDirection.endToStart) {
                                        myList[index].delete();
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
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
                                              isplus:
                                                  myList[index].financeValue! >
                                                      0
                                                  ? true
                                                  : false,
                                              financeModel: myList[index],
                                            ),
                                          ),
                                        );
                                      }
                                    },
                                    child: ListTile(
                                      minTileHeight: 60,
                                      leading: CircleAvatar(
                                        radius: 30,
                                        backgroundColor:
                                            myList[index].financeValue! > 0
                                            ? kSeconderyGreen
                                            : kSeconderyRed,
                                      ),
                                      title: Text("${myList[index].details}"),
                                      subtitle: Text(
                                        DateFormat.yMMMEd().format(
                                          myList[index].date!,
                                        ),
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
                              }
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }
            },
          ),
        );
      },
    );
  }
}
