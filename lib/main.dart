import 'package:flutter/material.dart';
import 'package:minibro/pages.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey, // กำหนดสีของพื้นที่ขอบที่ SafeArea ดันเข้ามา
      child: SafeArea(
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          home: const MyLinkTreeApp(),
        ),
      ),
    );
  }
}
