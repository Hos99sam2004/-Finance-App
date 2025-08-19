import 'package:finance/colors.dart';
import 'package:finance/database/notes/home.dart';
import 'package:finance/database/sqflite/db.dart';
import 'package:flutter/material.dart';

class Editnotes extends StatefulWidget {
  final String note;
  final String color;
  final String title;
  final int id;
  const Editnotes({
    super.key,
    required this.note,
    required this.color,
    required this.title,
    required this.id,
  });

  @override
  State<Editnotes> createState() => _EditnotesState();
}

class _EditnotesState extends State<Editnotes> {
  SqlDb sqlDb = SqlDb();
  GlobalKey<FormState> formstatekey = GlobalKey<FormState>();
  TextEditingController title = TextEditingController();
  TextEditingController note = TextEditingController();
  TextEditingController color = TextEditingController();
  @override
  @override
  void initState() {
    super.initState();
    title.text = widget.title;
    note.text = widget.note;
    color.text = widget.color;
  }

  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Editnotes')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: formstatekey,
          child: Column(
            children: [
              SizedBox(height: 20),
              TextFormField(
                controller: title,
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
                controller: note,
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
                controller: color,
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
                  //               INSERT INTO 'notes' ('note', 'title', 'color') VALUES ("${note.text}", "${title.text}", "${color.text}")

                  //   int response = await sqlDb.updateData('''
                  //     update notes set
                  //      note = "${note.text}",
                  //       title = "${title.text}",
                  //       color = "${color.text}"
                  //       where id = ${widget.id}

                  // ''');
                  int response = await sqlDb.update("notes", {
                    " note": "${note.text}",
                    "title": "${title.text}",
                    "color": "${color.text}",
                  }, "  id = ${widget.id}");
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
                child: Text('Edit Note', style: TextStyle(fontSize: 20)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
