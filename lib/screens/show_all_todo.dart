// ignore_for_file: sort_child_properties_last

import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app1/models/todo.dart';
import 'package:flutter_todo_iot_app1/screens/add_todo.dart';
import 'package:flutter_todo_iot_app1/screens/update_delete_todo.dart';
import 'package:flutter_todo_iot_app1/services/supabase_services.dart';

class ShowAllTodoUi extends StatefulWidget {
  const ShowAllTodoUi({super.key});

  @override
  State<ShowAllTodoUi> createState() => _ShowAllTodoUiState();
}

class _ShowAllTodoUiState extends State<ShowAllTodoUi> {
//สร้าง ออปเจ็กต์ของคลาส SupabaseServices
  final SupabaseServices supabaseServices = SupabaseServices();

//สร้างตัวแปรที่เก็บค่าข้อมูลที่ดึงมาจาก Supabase
  late Future<List<Todo>> todo;

  //สร้างฟังก์ชันสำหรับดึงข้อมูลจาก Supabase
  void getTodoAction() {
    setState(() {
      todo = supabaseServices.getTodo(context);
    });
  }

//เมธอดเริ่มต้นของ State
  @override
  void initState() {
    // TODO: implement initState
    // เรียกใช้ฟังก์ชันดึงข้อมูลจาก Supabase
    getTodoAction();
    super.initState();
  }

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
              'Show All Todo ',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 20),
            Expanded(
              child: FutureBuilder<List<Todo>>(
                  future: todo,
                  builder: (context, snapshot) {
                    // ตรวจสอบสถานะการเชื่อมต่อข้อมูลมาตรบหรือยัง
                    if (snapshot.connectionState == ConnectionState.waiting) {
                      return Center(
                        child: CircularProgressIndicator(
                          color: Color.fromARGB(255, 10, 13, 77),
                        ),
                      );
                    }
                    if (snapshot.hasError) {
                      return Center(
                        child: Text('เกิดข้อผิดพลาด: ${snapshot.error}'),
                      );
                    }
                    if (!snapshot.hasData || snapshot.data!.isEmpty) {
                      return Center(
                        child: Text('ไม่มีข้อมูลในระบบ'),
                      );
                    }
                    //กรณีโหลดข้อมูลสำเร็จ
                    final dataShow = snapshot.data!;

                    // นำข้อมูลที่ได้มาแสดงใน ListView
                    return ListView.builder(
                      itemCount: dataShow.length,
                      itemBuilder: (context, index) => Padding(
                        padding: const EdgeInsets.only(
                          left: 20.0,
                          right: 20.0,
                          bottom: 10.0,
                          top: 0.0,
                        ),
                        child: Card(
                          child: ListTile(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => UpdateDeleteTodoUi(
                                    todo: dataShow[index],
                                  ),
                                ),
                              ).then((value) {
                                // เมื่อย้อนกลับมาจากหน้า UpdateDeleteTodoUi ให้ทำการดึงข้อมูลใหม่
                                getTodoAction();
                              });
                            },
                            leading: Image.asset(
                              'assets/images/todo1.png',
                              height: 40,
                              width: 40,
                              fit: BoxFit.cover,
                            ),
                            title: Text(
                              dataShow[index].todo_title!,
                            ),
                            subtitle: Text(
                              dataShow[index].todo_detail!,
                            ),
                            trailing: Icon(
                              Icons.arrow_forward_ios,
                              color: Color.fromARGB(255, 10, 13, 77),
                            ),
                          ),
                        ),
                      ),
                    );
                  }),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => AddTodoUi(),
            ),
          ).then((value) {
            // เมื่อย้อนกลับมาจากหน้า AddTodoUi ให้ทำการดึงข้อมูลใหม่
            getTodoAction();
          });
        },
        child: Icon(
          Icons.add,
          color: Colors.white,
        ),
        backgroundColor: Color.fromARGB(255, 10, 13, 77),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}
