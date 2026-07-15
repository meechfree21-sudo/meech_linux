import 'package:flutter/material.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MeechLinuxApp());
}

class MeechLinuxApp extends StatelessWidget {
  const MeechLinuxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Meech Linux',
      theme: ThemeData.dark(),
      home: const HomeScreen(),
    );
  }
}