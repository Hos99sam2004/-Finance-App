import 'package:finance/colors.dart';
import 'package:finance/database/notes/home.dart';
import 'package:finance/database/sqflite/db.dart';
import 'package:flutter/material.dart';
// import 'package:sqflite/sqflite.dart';

class ScreenSqflite extends StatefulWidget {
  const ScreenSqflite({super.key});

  @override
  State<ScreenSqflite> createState() => _ScreenSqfliteState();
}

class _ScreenSqfliteState extends State<ScreenSqflite> {
  SqlDb sqfdb = SqlDb();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Sqflite Database")),
      body: Container(
        child: Column(
          children: [
            Center(
              child: ElevatedButton(
                child: const Text("Insert Database"),
                onPressed: () async {
                  int response = await sqfdb.insertData(
                    "INSERT INTO 'notes' ('note') VALUES ('test')",
                  );
                  print("response $response");
                },
                style: ButtonStyle(
                  textStyle: WidgetStatePropertyAll(TextStyle(fontSize: 20)),
                  backgroundColor: WidgetStatePropertyAll(kSeconderyRed),
                ),
              ),
            ),
            Center(
              child: ElevatedButton(
                child: const Text("Update Database"),
                onPressed: () async {
                  int response = await sqfdb.updateData(
                    "UPDATE 'notes' SET 'note' = 'test9Hossam' WHERE id = 1",
                  );
                  print("response $response");
                },
                style: ButtonStyle(
                  textStyle: WidgetStatePropertyAll(TextStyle(fontSize: 20)),
                  backgroundColor: WidgetStatePropertyAll(kSeconderyRed),
                ),
              ),
            ),
            Center(
              child: ElevatedButton(
                child: const Text("Read Database"),
                onPressed: () async {
                  List<Map> response = await sqfdb.readData(
                    "SELECT * FROM 'notes'",
                  );
                  print("response $response");
                },
                style: ButtonStyle(
                  textStyle: WidgetStatePropertyAll(TextStyle(fontSize: 20)),
                  backgroundColor: WidgetStatePropertyAll(kSeconderyGreen),
                ),
              ),
            ),
            Center(
              child: ElevatedButton(
                child: const Text("Delete Database"),
                onPressed: () async {
                  int response = await sqfdb.deleteData(
                    "DELETE FROM 'notes' WHERE id= 5",
                  );
                  print("response $response");
                },
                style: ButtonStyle(
                  textStyle: WidgetStatePropertyAll(TextStyle(fontSize: 20)),
                  backgroundColor: WidgetStatePropertyAll(kSeconderyGreen),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => Home()),
          );
        },
        child: const Icon(Icons.dashboard_customize_outlined),
      ),
    );
  }
}
