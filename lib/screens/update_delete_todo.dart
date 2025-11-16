import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app1/models/todo.dart';
import 'package:flutter_todo_iot_app1/services/supabase_services.dart';

class UpdateDeleteTodoUi extends StatefulWidget {
  //สร้างตัวแปรเพื่อรับค่าข้อมูล Todo ที่ส่งมาจากหน้า ShowAllTodo
  Todo? todo;
  UpdateDeleteTodoUi({
    super.key,
    this.todo, //รับค่าข้อมูล Todo ที่ส่งมาจากหน้า ShowAllTodo
  });

  @override
  State<UpdateDeleteTodoUi> createState() => _UpdateDeleteTodoUiState();
}

class _UpdateDeleteTodoUiState extends State<UpdateDeleteTodoUi> {
//สร้าง ออปเจ็กต์ของคลาส SupabaseServices
  final SupabaseServices supabaseServices = SupabaseServices();

// ตัวควบคุม TextField สามารถเพิ่มได้ที่นี่
  TextEditingController todotitleController = TextEditingController();
  TextEditingController tododetailController = TextEditingController();

  // เมธอด แสดง SnakeBar
  void showSnakeBar(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red,
      ),
    );
  }

  // เมธอด แสดง SnakeBarOK
  void showSnakeBarOk(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          msg,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.green,
      ),
    );
  }

  @override
  void initState() {
    todotitleController.text = widget.todo!.todo_title!;
    tododetailController.text = widget.todo!.todo_detail!;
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
      body: Padding(
        padding: const EdgeInsets.only(
          left: 20.0,
          right: 20.0,
        ),
        child: Center(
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
              Text(
                'เพิ่มงาน Todo',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.black,
                ),
              ),
              SizedBox(height: 20),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'ชื่องานของคุณ',
                  style: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 13, 13, 13),
                  ),
                ),
              ),
              SizedBox(height: 20),
              TextField(
                controller: todotitleController,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 10, 13, 77),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 10, 13, 77),
                    ),
                  ),
                  hintText: 'กรอกชื่องาน',
                ),
              ),
              SizedBox(height: 30),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'รายละเอียดงาน',
                  style: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 13, 13, 13),
                  ),
                ),
              ),
              TextField(
                controller: tododetailController,
                decoration: InputDecoration(
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 10, 13, 77),
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: const Color.fromARGB(255, 10, 13, 77),
                    ),
                  ),
                  hintText: 'กรอกราบละเอียดงาน',
                ),
                maxLines: 5,
              ),
              SizedBox(height: 30),
              ElevatedButton.icon(
                onPressed: () async {
                  // เพิ่มฟังก์ชันการบันทึกงานที่นี่
                  // เรืริ่มจาก validata UI
                  if (todotitleController.text.trim().length == 0) {
                    // หรือ if(tofotitleController.text.isEmpty){

                    showSnakeBar('เกิดข้อผิดพลาดป้อนชื่องาน:............');
                  } else if (tododetailController.text.trim().length == 0) {
                    showSnakeBar('เกิดข้อผิดพลาดป้อนรายละเอียดงาน:............');
                  } else {
                    // เอกข้อมูลไปบันทึกที่ฐานข้อมูล ผ่าน เมธอด updateTodo ที่สร้างใน SupabaseServices
                    // 1.แพ็กข้อมูล
                    Todo todo = Todo(
                      id: widget.todo!.id,
                      todo_title: todotitleController.text,
                      todo_detail: tododetailController.text,
                    );
                    // 2.เอาข้อมูลที่บันทึกไปยัง Supabase ผ่านเมธอด ีupdateTodo
                    bool result = await supabaseServices.updateTodo(todo);
                    if (result == true) {
                      showSnakeBarOk('บันทึกการแก้ไขข้อมูลสำเร็จ:............');
                      Navigator.pop(context); //ย้อนกลับไผหน้า ShowAllTodo
                    } else {
                      showSnakeBar('เกิดข้อผิดพลาดในการบันทึกแก้ไขข้อมูล:............');
                    }
                  }
                },
                icon: Icon(
                  Icons.save,
                  color: Colors.white,
                ),
                label: Text(
                  'บันทึกการแก้ไข',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 10, 13, 77),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    50.0,
                  ),
                ),
              ),
              SizedBox(height: 20),
              ElevatedButton.icon(
                onPressed: () async {
                  // เอก id  ไปบันทึกที่ฐานข้อมูล ผ่าน เมธอด updateTodo ที่สร้างใน SupabaseServices
                  // 1.ส่ง id ไปลบข้อมูล
                  Todo todo = Todo(
                    id: widget.todo!.id,
                  );
                  // 2.เอาข้อมูลที่บันทึกไปยัง Supabase ผ่านเมธอด ีupdateTodo
                  bool result = await supabaseServices.deleteTodo(todo);
                  if (result == true) {
                    showSnakeBarOk('ลบข้อมูลสำเร็จ:............');
                    Navigator.pop(context); //ย้อนกลับไผหน้า ShowAllTodo
                  } else {
                    showSnakeBar('เกิดข้อผิดพลาดในการลบข้อมูล:............');
                  }
                },
                icon: Icon(
                  Icons.cleaning_services,
                  color: Colors.white,
                ),
                label: Text(
                  'ลบข้อมูล',
                  style: TextStyle(
                    color: Colors.white,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color.fromARGB(255, 177, 21, 21),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                  fixedSize: Size(
                    MediaQuery.of(context).size.width,
                    50.0,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
