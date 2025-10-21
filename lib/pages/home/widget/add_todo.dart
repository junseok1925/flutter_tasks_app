import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class addTodoWidget extends StatelessWidget {
  addTodoWidget(this.titleText);

  String titleText;

  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Container(
      width: 400,
      height: 300,
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        spacing: 10,
        children: [
          Icon(
            CupertinoIcons.add_circled_solid,
            size: 100,
            color: Theme.of(context).iconTheme.color,
          ),
          const SizedBox(height: 12),
          const Text(
            '아직 할 일이 없음',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text(
            '할 일을 추가하고 $titleText에서\n할 일을 추적하세요.',
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 14, height: 1.5),
          ),
        ],
      ),
    );
  }
}
