import 'package:flutter/material.dart';
import 'package:offside_outlet/menu.dart' as menu;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Offside Outlet',
      theme: ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSwatch(primarySwatch: Colors.blue),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color.fromRGBO(59, 130, 246, 1),
        foregroundColor: Colors.white,
      ),
    ),
      home: menu.MyHomePage(colorScheme: Theme.of(context).colorScheme),
    );
  }
}