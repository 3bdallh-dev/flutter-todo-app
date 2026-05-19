import 'package:flutter/material.dart';

class addtasks extends StatelessWidget {
  final TextEditingController taskController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: Text("Add New Task"),
          centerTitle: true,
        ),
        body: Padding(
            padding: EdgeInsets.all(20),
            child: Column(
              children: [
                TextField(
                  controller: taskController,
                  decoration: InputDecoration(
                    labelText: "enter your task",
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                    fillColor: Colors.blue[100],
                    filled: true,
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    String newTask = taskController.text;
                    if (newTask.isNotEmpty) {
                      Navigator.pop(context, newTask);
                    }
                  },
                  child: Text("Add Task"),
                ),
              ],
            )));
  }
}
