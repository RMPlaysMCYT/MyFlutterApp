import 'package:flutter/material.dart';

class TodoListScreen extends StatefulWidget {
  const TodoListScreen({super.key});

  @override
  State<TodoListScreen> createState() => _TodoListScreenState();
}

class _TodoListScreenState extends State<TodoListScreen> {
  TextEditingController todoController = TextEditingController();

  void greetUser() {
    print('Hello ${todoController.text}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      /// Center Container
      body: Center(
        /// Padding Widget
        child: Padding(
          padding: const EdgeInsets.all(30.0),
          /// Column Widget
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Spacer(),
              /// Text Field
              TextField(
                controller: todoController,
                decoration: InputDecoration(
                  border: OutlineInputBorder(),
                  hintText: 'This is the To-Do List Screen',
                ),
              ),
              /// Save Button
              ElevatedButton(onPressed: greetUser, child: Text('Save')),
            ],
          ),
        ),
      ),
    );
  }
}
