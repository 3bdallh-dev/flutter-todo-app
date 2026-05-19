import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hello/thired-screen.dart';

class TasksScreen extends StatefulWidget {
  @override
  _TasksScreenState createState() => _TasksScreenState();
}

class _TasksScreenState extends State<TasksScreen> {
  final box = Hive.box('tasksBox');
  List tasks = [];
  // final List<Map<String, dynamic>>tasks =
  // [
  //   {"title":"studt flutter","isdone":false},
  //   {
  //     "title":"go to gym",
  //     "isdone":true
  //   }
  // ];

  @override
  void initState() {
    super.initState();
    tasks = box.get('taskslist', defaultValue: []);
  }

  // #############################
  void saveTasks() {
    box.put('taskslist', tasks);
  }

  // ###################################
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(0, 0, 0, 0),
        title: Text(" My tasks"),
        centerTitle: true,
      ),

      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (context, index) {
          return GestureDetector(
            onTap: () {
              print("Tapped on ${tasks[index]}");
            },
            child: Container(
              margin: EdgeInsets.all(10),
              padding: EdgeInsets.all(15),
              decoration: BoxDecoration(
                  color: tasks[index]["isdone"]
                      ? Colors.green[300]
                      : Colors.grey[200],
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(
                      style: BorderStyle.solid,
                      width: 0.8,
                      color: Colors.grey)),
              child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: Icon(
                        tasks[index]["isdone"]
                            ? Icons.check_circle_outline_outlined
                            : Icons.circle_outlined,
                      ),
                      onPressed: () {
                        setState(() {
                          tasks[index]["isdone"] = !tasks[index]["isdone"];
                        });
                        box.put('taskslist', tasks);
                      },
                    ),
                    //  Icon(Icons.check_box_outline_blank),
                    Text(
                      tasks[index]["title"],
                      style: TextStyle(
                          fontSize: 18,
                          decoration: tasks[index]["isdone"]
                              ? TextDecoration.lineThrough
                              : TextDecoration.none),
                    ),

                    IconButton(
                      icon: Icon(Icons.delete),
                      onPressed: () {
                        setState(() {
                          tasks.removeAt(index);
                        });
                        saveTasks();
                      },
                    )
                  ]),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final newtask = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => addtasks(),
            ),
          );
          if (newtask != null) {
            setState(() {
              tasks.add({"title": newtask, "isdone": false});
            });
            saveTasks();
          }
        },
        child: Icon(Icons.add),
      ),
      // backgroundColor: const Color.fromARGB(179, 247, 140, 18),
      // bottomNavigationBar
      bottomNavigationBar: Container(
        // color: Colors.blue[100],
        padding: EdgeInsets.all(12),
        child: ElevatedButton(
          onPressed: () async {
            final newtask = await Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => addtasks(),
              ),
            );
            if (newtask != null) {
              setState(() {
                tasks.add({"title": newtask, "isdone": false});
              });
              saveTasks();
            }
          },
          child: Text(
            "make new task",
            style: TextStyle(color: Colors.white),
          ),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color.fromARGB(255, 169, 75, 224),
          ),
        ),
      ),
    );
  }
}
