import 'package:finance/colors.dart';
import 'package:finance/database/notes/home.dart';
import 'package:finance/database/sqflite/db.dart';
import 'package:flutter/material.dart';

class Addnotes extends StatefulWidget {
  const Addnotes({super.key});

  @override
  State<Addnotes> createState() => _AddnotesState();
}

class _AddnotesState extends State<Addnotes> {
  SqlDb sqlDb = SqlDb();
  GlobalKey<FormState> formstatekey = GlobalKey<FormState>();
  TextEditingController titleController = TextEditingController();
  TextEditingController noteController = TextEditingController();
  TextEditingController colorController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Addnotes')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formstatekey,
          child: Column(
            children: [
              SizedBox(height: 20),
              TextFormField(
                controller: titleController,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Title";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Title',
                  prefixIcon: Icon(Icons.title),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: noteController,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter note";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Note',
                  prefixIcon: Icon(Icons.note_add),
                ),
              ),
              SizedBox(height: 20),
              TextFormField(
                controller: colorController,
                validator: (value) {
                  if (value!.isEmpty) {
                    return "Enter Color";
                  }
                  return null;
                },
                decoration: InputDecoration(
                  hintText: 'Color',
                  prefixIcon: Icon(Icons.color_lens_outlined),
                ),
              ),
              SizedBox(height: 50),
              MaterialButton(
                height: 50,
                minWidth: double.infinity,
                color: kPrimaryGreen,
                textColor: Colors.white,
                elevation: 10,
                onPressed: () async {
                  //   int response = await sqlDb.insertData('''
                  // INSERT INTO 'notes' ('note', 'title', 'color') VALUES ("${noteController.text}", "${titleController.text}", "${colorController.text}")

                  // ''');
                  int response = await sqlDb.insert("notes", {
                    "note": "${noteController.text}",
                    "title": "${titleController.text}",
                    "color": "${colorController.text}",
                  });
                  print(
                    "response $response ======================================================",
                  );
                  if (response > 0) {
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(builder: (context) => Home()),
                      (route) => false,
                    );
                  }
                },
                child: Text('Add Note', style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
