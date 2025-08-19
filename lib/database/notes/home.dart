import 'package:finance/colors.dart';
import 'package:finance/database/notes/editnotes.dart';
import 'package:finance/database/sqflite/db.dart';
import 'package:flutter/material.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  SqlDb sqlDb = SqlDb();
  bool isloading = true;
  List notes = [];
  read() async {
    List<Map> response = await sqlDb.read("notes");
    notes.addAll(response);
    isloading = false;
    if (this.mounted) {
      setState(() {});
    }
  }

  @override
  void initState() {
    read();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Notes"),
        backgroundColor: kSeconderyGreen,
        actions: [
          IconButton(
            icon: const Icon(
              Icons.delete_forever_outlined,
              color: Colors.black,
              size: 30,
            ),
            onPressed: () async {
              await sqlDb.DeleteDB();
              setState(() async {});
            },
          ),
        ],
      ),
      body: isloading
          ? const Center(child: CircularProgressIndicator())
          : Container(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(15.0),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: notes.length,
                    itemBuilder: (context, index) {
                      return Card(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadiusGeometry.circular(12),
                        ),
                        child: ListTile(
                          leading: CircleAvatar(
                            radius: 30,
                            backgroundColor: kSeconderyGreen,
                          ),
                          title: Text("${notes[index]['note']}"),
                          isThreeLine: true,
                          subtitle: Text("${notes[index]['title']}"),
                          trailing: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(
                                  Icons.edit_attributes,
                                  color: Colors.black,
                                ),
                                onPressed: () async {
                                  Navigator.of(context).push(
                                    MaterialPageRoute(
                                      builder: (context) => Editnotes(
                                        note: notes[index]['note'],
                                        color: notes[index]['color'],
                                        title: notes[index]['title'],
                                        id: notes[index]['id'],
                                      ),
                                    ),
                                  );
                                },
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.delete,
                                  color: Colors.red,
                                ),
                                onPressed: () async {
                                  // int response = await sqlDb.deleteData(
                                  //   "DELETE FROM 'notes' WHERE id = ${notes[index]['id']}",
                                  // );
                                  int response = await sqlDb.delete(
                                    "notes",
                                    "id = ${notes[index]['id']}",
                                  );
                                  if (response > 0) {
                                    notes.removeWhere(
                                      (element) =>
                                          element['id'] == notes[index]['id'],
                                    );
                                    setState(() {});
                                  }
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: kSeconderyGreen,
        child: const Icon(Icons.add),
        onPressed: () {
          Navigator.pushNamed(context, "/add");
        },
      ),
    );
  }
}
