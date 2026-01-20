import 'package:flutter/material.dart';
import 'package:simple_todo_app/utils/dialogBox.dart';
import 'package:simple_todo_app/utils/todoLists.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState()=>_HomePageState();
}

class _HomePageState extends State<HomePage> {

  final _myhoodBox = Hive.openBox('mybox');

  List todoList = [
    ['SAMPLE ToDo', false],
  ];

  final _controller = TextEditingController();


  void saveNewTask(){
    setState(() {
      todoList.add([_controller.text, false]);
      _controller.clear();
      Navigator.of(context).pop();
    });
  }

  void checkboxChanged(bool? value, int index){
    setState(() {
      todoList[index][1] = value;
    });
  }

  void createNewTask(){
    showDialog(context: context, builder: (context){
      return Dialogbox(
        textEditingCTRLLER: _controller,
        onSaved: saveNewTask,
        onCanceled: () => Navigator.of(context).pop() ,
      );
    });
  }

  void deleteTask(int index){
    setState(() {
      todoList.removeAt(index);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.greenAccent,
      appBar: AppBar(
        title: const Text('Simple ToDo App'),
        elevation: 0.0,
        centerTitle: true,
        backgroundColor: const Color.fromARGB(255, 89, 205, 93),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: createNewTask,
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white,),
      ),
      body: ListView.builder(
        itemCount: todoList.length,
        itemBuilder: (context, index){
          return TodoListsCont(
            TaskName: todoList[index][0], 
            taskCompleted: todoList[index][1], 
            onChanged: (value) => checkboxChanged(value, index),
            onDelete: (context) => deleteTask(index),

          );
        },
      ),
    );
  }
}