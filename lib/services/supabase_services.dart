// คลาสนี้ใช้สำหรับจัดการบริการที่เกี่ยวข้องกับ Supabase (CRUD)
// C เพิ่ม
//R อ่าน
//U อัปเดต
//D ลบ
import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app1/models/todo.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseServices {
  // สร้างอินสแตนซ์ของ SupabaseClient
  final SupabaseClient supabase = Supabase.instance.client;

  //สร้างตัวแปรเก็บชื่อตารางที่จะทำงานด้วยใน Supabase
  final String tableName = 'todo_tb';

  // สร้างฟังก์ชันสำหรับดึงข้อมูลทั้งหมดจากตาราง todo_tbใน Supabase
  Future<List<Todo>> getTodo(context) async {
    try {
      // ดึงข้อมูลจากตาราง todo_tb ใน Supabase มาเก็บไว้ในตัวแปร date
      final data = await supabase
          .from(tableName) //จากตาราง todo_tb
          .select('*') // เลือกทุกคอลัมน์
          .order('created_at', ascending: false); // เรียงลำดับข้อมูลจากใหม่ไปเก่า

      // แปลงข้อมูลที่ดึงมาเป็น List<Todo>     เพื่อให้สามารถนำไปใช้งานได้ง่ายขึ้น
      final List<Todo> todo = data.map((e) => Todo.fromMap(e)).toList();
      //ส่งค่าผลการดึงข้อมูลไปใช้งาน
      return todo;
    } catch (ex) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            'เกิดข้อผิดพลาดในการดึงข้อมูล: $ex',
            style: TextStyle(
              color: Colors.white,
            ),
          ),
          backgroundColor: Colors.red,
        ),
      );
      throw Exception('เกิดข้อผิดพลาดในการดึงข้อมูล: $ex');
    }
  }

  // สร้งค์ชันสำหรับเพิ่มข้อมูลใหม่ลงในตาราง todo_tb ใน Supabase
  Future<bool> addTodo(Todo todo) async {
    // แปลงข้อมูลจาก App เพื่อส่งไปยัง Supabase
    final todoMap = todo.toMapForAdd();
    // ส่งข้อมูลไปยัง Supabase
    try {
      // โค้ดตัวนนี้ส่งไปบันท
      await supabase.from('todo_tb').insert(todoMap);
      return true;
    } catch (ex) {
      print('เกิดข้อผิดพลาดในการเพิ่มข้อมูล: $ex');
      return false;
    }
  }

  // สร้างฟังก์ชันสำหรับอัปเดตข้อมูลในตาราง todo_tb ใน Supabase
  Future<bool> updateTodo(Todo todo) async {
    // แปลงข้อมูลจาก App เพื่อส่งไปยัง Supabase   แก้ไข
    final todoMap = todo.toMapForUpdate();
    // ส่งข้อมูลไปยัง Supabase
    try {
      // โค้ดตัวนนี้ส่งไปบันท แก้ไข
      await supabase.from('todo_tb').update(todoMap).eq('id', todo.id!);
      return true;
    } catch (ex) {
      print('เกิดข้อผิดพลาดในการแก้ไขข้อมูล: $ex');
      return false;
    }
  }

  // สร้างฟังก์ชันสำหรับลบข้อมูลจากตาราง todo_tb ใน Supabase
  Future<bool> deleteTodo(Todo todo) async {
    // เวลาลบไม่ต้องส่งข้อมูล แต้มีเงื่อนไข id เพื่อระบุว่าจะลบข้อมูลแถวไหน
    try {
      // โค้ดตัวนนี้ส่งไปลบ
      await supabase.from('todo_tb').delete().eq('id', todo.id!);
      return true;
    } catch (ex) {
      print('เกิดข้อผิดพลาดในการลบข้อมูล: $ex');
      return false;
    }
  }
}
