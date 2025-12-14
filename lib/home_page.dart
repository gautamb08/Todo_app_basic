import 'package:flutter/material.dart';
import 'package:todo_app/utils/dialog_box.dart';
import 'package:todo_app/utils/todo_item.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {

  final _controller = TextEditingController();

List TodoList = [
  ["Todo", false],
  ["Todo", false],
  ["Todo", false],
  ["Todo", false],
  ["Todo", false],
  ["Todo", false],
  
  ];

  void checkBoxChanged(bool? value, int index){
    setState(() {
      TodoList[index][1] = !TodoList[index][1];
    });
  }

  void saveNewTask(){
    setState(() {
      TodoList.add([_controller.text, false]);
      _controller.clear();
      Navigator.of(context).pop();
    });
  }

  void createNewTask(){
    showDialog(
      context: context, 
      builder: (context){
      return DialogBox(
        controller: _controller, 
        onSave: saveNewTask, 
        onCancel: () => Navigator.of(context).pop(),
        );
    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.deepPurple[200],
      appBar: AppBar(
        title: Text("Todo"),
        backgroundColor: Colors.deepPurple,
        elevation: 10,
      ),
      floatingActionButton: FloatingActionButton(
        onPressed:createNewTask, 
        child: Icon(Icons.add),
        ),
      body: ListView.builder(
        itemCount: TodoList.length,
        itemBuilder:(context, index) {
          return TodoItem(
            isChecked: TodoList[index][1], 
            totdText: TodoList[index][0], 
            onChanged: (value) => checkBoxChanged(value, index));
        },)
    );
  }
}