import 'package:finance/database/notes/addnotes.dart';
import 'package:finance/pages/Models/finance_model.dart';
import 'package:finance/pages/SplashOnboarding/SplashScreen.dart';
import 'package:finance/pages/home/Cubit/fetch_data_cubit.dart';
// import 'package:finance/pages/Plus_Page/plus_Page.dart';
import 'package:finance/pages/home/home.dart';
// import 'package:finance/database/sqflite/Screen.dart';
// import 'package:finance/pages/home/home.dart';
// import 'package:finance/pages/SplashOnboarding/SplashScreen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);
  await Hive.initFlutter();
  Hive.registerAdapter(FinanceModelAdapter());
  await Hive.openBox("darkModeBox");
  await Hive.openBox<FinanceModel>("financeBox");
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FetchDataCubit(),
      child: ValueListenableBuilder(
        valueListenable: Hive.box("darkModeBox").listenable(),
        builder: (context, box, child) {
          var darkMode = box.get("darkMode", defaultValue: false);
        
          return MaterialApp(
            debugShowCheckedModeBanner: false,
            routes: {
              "/add": (context) => const Addnotes(),
              "/fhome": (context) => const FHome(),
            },
            title: 'Finance',
            darkTheme: ThemeData.dark(),
            themeMode: darkMode ? ThemeMode.dark : ThemeMode.light,
            theme: ThemeData(),
            home:  Splashscreen(),
          );
        },
      ),
    );
  }
}
