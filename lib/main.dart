import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:keep_notes/sliver_appbar/test_sliver_appbar.dart';

import 'notes.dart';

void main()
{
  runApp(MyNotes());
}

class MyNotes extends StatefulWidget {
  const MyNotes({super.key});

  @override
  State<MyNotes> createState() => _MyNotesState();
}

class _MyNotesState extends State<MyNotes> {

  ThemeMode _themeMode = ThemeMode.dark;

  void toggleTheme(){
    setState(() {
      _themeMode = _themeMode == ThemeMode.dark ? ThemeMode.light : ThemeMode.dark;
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Notes App',
      theme: ThemeData(),
      darkTheme: ThemeData(),
      themeMode: _themeMode,
      home: Notes(onToggleTheme: toggleTheme,),
    );
  }
}
