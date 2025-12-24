import 'package:flutter/material.dart';
import 'package:firebase_database/firebase_database.dart';
import 'task_model.dart';

class CrudPage extends StatefulWidget {
  @override
  _CrudPageState createState() => _CrudPageState();
}

class _CrudPageState extends State<CrudPage> {
  final taskController = TextEditingController();
  final db = FirebaseDatabase.instance.ref("tasks");
  String? editId;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Firebase CRUD Tasks")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: taskController,
              decoration: InputDecoration(
                labelText: "Enter Task",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 10),
            ElevatedButton(
              child: Text(editId == null ? "Add Task" : "Update Task"),
              onPressed: () {
                if (taskController.text.isEmpty) return;

                if (editId == null) {
                  db.push().set({"title": taskController.text});
                } else {
                  db.child(editId!).update({"title": taskController.text});
                  editId = null;
                }

                taskController.clear();
              },
            ),
            SizedBox(height: 20),
            Expanded(
              child: StreamBuilder(
                stream: db.onValue,
                builder: (context, snapshot) {
                  if (!snapshot.hasData ||
                      snapshot.data == null ||
                      (snapshot.data! as DatabaseEvent).snapshot.value == null) {
                    return Center(child: Text("No Tasks Found"));
                  }

                  final data =
                  (snapshot.data! as DatabaseEvent).snapshot.value as Map;

                  final tasks = data.entries
                      .map((e) => TaskModel.fromMap(e.key, e.value))
                      .toList();

                  return ListView.builder(
                    itemCount: tasks.length,
                    itemBuilder: (context, index) {
                      final t = tasks[index];

                      return Card(
                        child: ListTile(
                          title: Text(t.title),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: Icon(Icons.edit, color: Colors.blue),
                                onPressed: () {
                                  editId = t.id;
                                  taskController.text = t.title;
                                },
                              ),
                              IconButton(
                                icon: Icon(Icons.delete, color: Colors.red),
                                onPressed: () {
                                  db.child(t.id).remove();
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            )
          ],
        ),
      ),
    );
  }
}
