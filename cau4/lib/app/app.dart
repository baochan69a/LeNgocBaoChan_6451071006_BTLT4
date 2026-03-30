import 'package:flutter/material.dart';
import '../views/appointment_view.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1B504C),
          elevation: 0,
        ),
      ),
      home: const AppointmentView(),
    );
  }
}
