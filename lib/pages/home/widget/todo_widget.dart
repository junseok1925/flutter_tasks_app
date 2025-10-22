import 'package:flutter/material.dart';

class TodoWidget extends StatelessWidget {
  TodoWidget({required this.title, required this.isDone, this.onToggle});

  String title;
  bool isDone;
  final VoidCallback? onToggle; // ✅ 체크 상태 변경 콜백

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.black12), // 불투명도 12를 가진 black
        borderRadius: BorderRadius.circular(8),
      ),
      padding: EdgeInsets.all(20),
      child: Row(
        children: [
          GestureDetector(
            onTap: onToggle,
            child: Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Colors.black12),
                color: isDone ? Colors.blue : null,
              ),
              child: isDone
                  ? Icon(Icons.check, color: Colors.white, size: 16)
                  : null,
            ),
          ),
          SizedBox(width: 20),
          Expanded(
            child: Text(title),
          ), // 텍스트가 길어져서 넘어가지 않게 하기 위해 (부모위젯이 지금 없어서 그럼)
        ],
      ),
    );
  }
}
