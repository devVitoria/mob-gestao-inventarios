import 'package:flutter/material.dart';
import 'package:flutter_application_1/pages/home-page.dart';
import 'package:flutter_application_1/pages/login-page.dart';
import 'package:flutter_application_1/routes.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "App Mobile 3",
      theme:  ThemeData(colorSchemeSeed: Colors.cyan[100]),
      initialRoute: Routes.login,
      routes: {
        Routes.login: (_) => LoginPage(),
        Routes.home: (_) => HomePage(),
      },
      onUnknownRoute: (settings) => MaterialPageRoute(builder: (_) => LoginPage()),
    );
  }
}
