import 'package:flutter/material.dart';
import 'package:simple_todo_app/utils/MyButtons.dart';

// ignore: must_be_immutable
class Dialogbox extends StatelessWidget {
  final textEditingCTRLLER;

  VoidCallback onSaved;
  VoidCallback onCanceled;

  Dialogbox({
    super.key,
    required this.textEditingCTRLLER,
    required this.onSaved,
    required this.onCanceled,
  });

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      content: Container(
        height: 120,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: textEditingCTRLLER,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                hintText: 'Add a new task',
              ),
            ),
            SizedBox(width: 120, height: 20),
            Row(
              children: [
                MyButtons(buttonText: 'Save', onPressed: onSaved),
                SizedBox(width: 20),
                MyButtons(buttonText: 'Cancel', onPressed: onCanceled),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
