import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_tasks_app/pages/home/widget/add_todo.dart';
import 'package:flutter_tasks_app/pages/home/widget/add_todo_input.dart';
import 'package:flutter_tasks_app/pages/home/widget/todo_widget.dart'; // ✅ TodoWidget import

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, dynamic>> todos = []; // ✅ Map 형태

  @override
  Widget build(BuildContext context) {
    final titleText = '준석`s Tasks';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          titleText,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: ListView(
        padding: EdgeInsets.all(20),
        children: [
          if (todos.isEmpty)
            addTodoWidget(titleText)
          else
            ...todos.asMap().entries.map((entry) {
              int index = entry.key;
              var todo = entry.value;
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: TodoWidget(
                  title: todo['title'],
                  isDone: todo['isDone'],
                  onToggle: () {
                    setState(() {
                      todos[index]['isDone'] = !todos[index]['isDone'];
                    });
                  },
                ),
              );
            }),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        shape: CircleBorder(),
        child: Icon(CupertinoIcons.add),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            builder: (context) {
              return TodoInputSheet(
                onSubmit: (value) {
                  setState(() {
                    todos.add({
                      'title': value,
                      'isDone': false, // 기본값: 완료 안됨
                    });
                  });
                  Navigator.pop(context);
                },
              );
            },
          );
        },
      ),
    );
  }
}
