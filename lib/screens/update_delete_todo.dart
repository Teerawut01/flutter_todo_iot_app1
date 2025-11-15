import 'package:flutter/material.dart';

class UpdateDeleteTodoUi extends StatefulWidget {
  const UpdateDeleteTodoUi({super.key});

  @override
  State<UpdateDeleteTodoUi> createState() => _UpdateDeleteTodoUiState();
}

class _UpdateDeleteTodoUiState extends State<UpdateDeleteTodoUi> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 10, 13, 77),
        title: Text(
          'Todo App ',
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(
            Icons.arrow_back,
            color: Colors.white,
          ),
        ),
      ),
      body: Center(
        child: Column(
          children: [
            SizedBox(height: 20),
            Image.asset(
              'assets/images/todo1.png',
              height: 150,
              width: 150,
              fit: BoxFit.cover,
            ),
            SizedBox(height: 20),
            Text(
              'แก้ไข/ลบ งาน Todo',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
