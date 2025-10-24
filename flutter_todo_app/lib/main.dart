import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_todo_app/firebase_options.web.dart';
import 'package:flutter_todo_app/to_do_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: firebaseWebOptions);
  runApp(ToDoApp());
}

class ToDoApp extends StatelessWidget {
 
  const ToDoApp({super.key});

  
  @override
  Widget build(BuildContext context) {

    return MaterialApp(
      title: 'To-Do Simples',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: ToDoScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}
