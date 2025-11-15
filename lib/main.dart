import 'package:flutter/material.dart';
import 'package:flutter_todo_iot_app1/screens/show_all_todo.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

void main() async {
  // ตั้งค่าการใช้งาน Supabase ----------------------------
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://qfqyphpjqwthbshrnefz.supabase.co',
    anonKey:
        'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InFmcXlwaHBqcXd0aGJzaHJuZWZ6Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3NjMxODM5NjEsImV4cCI6MjA3ODc1OTk2MX0.ZRTEjsSZk4IYUzKp8iVfiue0xIJ5etvuW9dGlSQJBLQ',
  );
// ------------------------------------------------
  runApp(
    FlutterTodoIoTApp(),
  );
}

//+++++++++++++++++++++++++++++++++++++++++++++++++
class FlutterTodoIoTApp extends StatefulWidget {
  const FlutterTodoIoTApp({super.key});

  @override
  State<FlutterTodoIoTApp> createState() => _FlutterTodoIoTAppState();
}

class _FlutterTodoIoTAppState extends State<FlutterTodoIoTApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ShowAllTodoUi(),
      theme: ThemeData(
        textTheme: GoogleFonts.kanitTextTheme(
          Theme.of(context).textTheme,
        ),
      ),
    );
  }
}
