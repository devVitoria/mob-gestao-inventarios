import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_application_1/model/user.dart';
import 'package:flutter_application_1/pages/about-page.dart';
import 'package:flutter_application_1/pages/count.dart';
import 'package:flutter_application_1/pages/home-page.dart';
import 'package:flutter_application_1/pages/inventory-create.dart';
import 'package:flutter_application_1/pages/create-produto.dart';
import 'package:flutter_application_1/pages/inventory-edit.dart';
import 'package:flutter_application_1/pages/login-page.dart';
import 'package:flutter_application_1/pages/map-page.dart';
import 'package:flutter_application_1/pages/register-page.dart';
import 'package:flutter_application_1/pages/settings-page.dart';
import 'package:flutter_application_1/routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final prefs = await SharedPreferences.getInstance();
  final colorValue = prefs.getInt('themeColor');
  final Color initialColor = colorValue != null
      ? Color(colorValue)
      : const Color(0xFF030330); 

  runApp(MyApp(initialColor: initialColor));
}

class MyApp extends StatefulWidget {
  final Color initialColor;
  const MyApp({super.key, required this.initialColor});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  late Color _seedColor;

  @override
  void initState() {
    super.initState();
    _seedColor = widget.initialColor;
  }

  Future<void> updateTheme(Color newColor) async {
    setState(() => _seedColor = newColor);
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeColor', newColor.value);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "App Mobile 3",
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: _seedColor),
      ),
      initialRoute: Routes.login,
      routes: {
        Routes.login: (_) => const LoginPage(),
        Routes.register: (_) => const RegisterPage(),
        Routes.map: (_) => const MapPage(),
        Routes.invcreate: (_) => const InventoryCreatePage(),
        Routes.createprod: (_) => const CreateProdutoPage(),
        Routes.invedit: (_) => const InventoryEditPage(),
        Routes.about: (_) => const AboutPage(),
        Routes.settings: (_) => SettingsPage(onColorChanged: updateTheme),
        Routes.count: (_) => const CountPage(),
      },
      onGenerateRoute: (settings) {
        if (settings.name == Routes.home) {
          final args = settings.arguments as Map<String, dynamic>;
          final user = args['user'] as User;
          return MaterialPageRoute(builder: (_) => HomePage(user: user));
        } else {
          return MaterialPageRoute(builder: (_) => const LoginPage());
        }
      },
      onUnknownRoute: (settings) =>
          MaterialPageRoute(builder: (_) => const LoginPage()),
    );
  }
}
