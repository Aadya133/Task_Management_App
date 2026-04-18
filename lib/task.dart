import 'package:flutter/material.dart';

class Task {
  String title;
  DateTime dateTime;
  bool isDone;

  Task(this.title, this.dateTime, {this.isDone = false});
}

class TaskPage extends StatefulWidget {
  @override
  _TaskPageState createState() => _TaskPageState();
}

class _TaskPageState extends State<TaskPage> {
  List<Task> tasks = [];

  String formatTime(DateTime dt) {
    String h = dt.hour.toString().padLeft(2, '0');
    String m = dt.minute.toString().padLeft(2, '0');
    return "$h:$m";
  }

  void addTask() async {
    TextEditingController controller = TextEditingController();

    DateTime? date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (date != null && time != null) {
      DateTime finalDate = DateTime(
        date.year, date.month, date.day,
        time.hour, time.minute,
      );

      showDialog(
        context: context,
        builder: (_) => AlertDialog(
          title: Text("Add Task"),
          content: TextField(
            controller: controller,
            decoration: InputDecoration(labelText: "Task Title"),
          ),
          actions: [
            ElevatedButton(
              onPressed: () {
                setState(() {
                  tasks.add(Task(controller.text, finalDate));
                });
                Navigator.pop(context);
              },
              child: Text("Add"),
            )
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200],
      appBar: AppBar(
        backgroundColor: Colors.blue,
        elevation: 4,
        title: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.check_circle, color: Colors.white),
            SizedBox(width: 8),
            Text(
              "Tasks",
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: tasks.length,
        itemBuilder: (_, i) {
          return Card(
            color: Colors.white,
            margin: EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: ListTile(
              title: Text(
                tasks[i].title,
                style: TextStyle(
                  color: Colors.black,
                  decoration: tasks[i].isDone
                      ? TextDecoration.lineThrough
                      : null,
                ),
              ),
              subtitle: Text(
                formatTime(tasks[i].dateTime),
                style: TextStyle(color: Colors.grey[700]),
              ),
              onTap: () {
                setState(() {
                  tasks[i].isDone = !tasks[i].isDone;
                });
              },
              trailing: IconButton(
                icon: Icon(Icons.delete, color: Colors.red),
                onPressed: () {
                  setState(() => tasks.removeAt(i));
                },
              ),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.blue,
        onPressed: addTask,
        child: Icon(Icons.add, color: Colors.white,),
      ),
    );
  }
}