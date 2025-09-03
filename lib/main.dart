
import 'package:flutter/material.dart';
import 'package:notes_app/screens/notes_screen.dart';

void main(){
  runApp(const NotesApp());
}

class NotesApp extends StatelessWidget {
  const NotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Notes App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blueGrey,

      ),
      home: NotesScreen(),
    );
  }
}

