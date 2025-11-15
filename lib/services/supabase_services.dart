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

  // สร้างฟังก์ชันสำหรับอัปเดตข้อมูลในตาราง todo_tb ใน Supabase

  // สร้างฟังก์ชันสำหรับลบข้อมูลจากตาราง todo_tb ใน Supabase
}
