import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/services.dart';
import 'package:flutter_tasks_app/pages/home/widget/add_todo.dart';
import 'package:flutter_tasks_app/pages/home/widget/add_todo_input.dart';

class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // TextEditingController controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final titleText = '준석`s Tasks';

    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        title: Text(
          titleText,
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Stack(children: [addTodoWidget(titleText)]),
      ),

      // 오른쪽 하단 추가 버튼
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          //모달 형태의 BottomSheet를 하단에서 띄운다
          showModalBottomSheet(
            context: context,
            isScrollControlled: true, // BottomSheet가 키보드 높이에 따라 밀려 올라가도록 설정
            // 모서리 설정(둥글게)
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
            ),
            builder: (context) {
              return TodoInputSheet(
                onSubmit: (value) {
                  // 실제 ToDo 저장 로직
                  print("새 할 일: $value");
                },
              );
            },
          );
        },
        shape: const CircleBorder(),
        child: const Icon(CupertinoIcons.add),
      ),
    );
  }
}
