import 'package:flutter/material.dart';
import '../views/personal_form_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Thông Tin Cá Nhân',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: false,
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: const Color(0xFFEFF3F2),
      ),
      home: const PersonalFormView(),
    );
  }
}
