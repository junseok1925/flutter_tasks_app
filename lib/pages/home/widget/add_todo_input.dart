import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class TodoInputSheet extends StatelessWidget {
  // 외부에서 값(onSubmit)을 전달 받는다 (home_page.dart)
  final void Function(String) onSubmit;
  // onSubmit : 매개변수
  const TodoInputSheet({super.key, required this.onSubmit});

  @override
  Widget build(BuildContext context) {
    //TextField 내용 읽기/관리
    final TextEditingController controller = TextEditingController();
    //TextField의 포커스 제어 (자동 포커스, 키보드 열기 등)
    final FocusNode focusNode = FocusNode();

    String todoTitle = '';

    return Padding(
      padding: EdgeInsets.fromLTRB(
        20,
        12,
        20,
        MediaQuery.of(
          context,
        ).viewInsets.bottom, // 키보드가 올라올 때 BottomSheet가 자동으로 밀려 올라옴
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // 내용만큼 높이
        children: [
          // 1. 제목 입력
          TextField(
            controller: controller, //TextField 값 읽기/초기화
            focusNode:
                focusNode, // showModalBottomSheet가 열리면 자동으로 입력창에 키보드 포커스 활성화
            autofocus: true, // 키보드 포커스 활성화하기
            style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
            // textInputAction: TextInputAction.next, // 다음 TextField로 이동
            onSubmitted: (title) {
              // 완료 시 처리
              print("새 할 일 제목: $title");
              Navigator.pop(context);
            },
            decoration: InputDecoration(
              hintText: "새 할 일",
              hintStyle: TextStyle(color: Colors.grey),
              border: InputBorder.none, // 테두리 제거
            ),
          ),
          const SizedBox(height: 12), // 간격

          Row(
            children: [
              Icon(Icons.short_text_rounded, size: 30),
              SizedBox(width: 20),
              Icon(Icons.star_border, size: 30),
              Spacer(),
              TextButton(
                onPressed: () {
                  todoTitle = controller.text;
                  onSubmit(todoTitle); // 전달 받은 onSubmit 함수 실행
                },
                child: Text(
                  '저장',
                  style: TextStyle(color: Colors.grey, fontSize: 15),
                ),
              ),
              SizedBox(height: 40),
            ],
          ),
        ],
      ),
    );
  }
}
