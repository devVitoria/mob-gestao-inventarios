import 'package:flutter/material.dart';
import 'package:flutter_application_1/loginPage.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange),
      ),
      home: const MyHomePage(title: 'Home VI'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});

  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  final Map<String, Color> colors = {
    'blue': Colors.blue,
    'red': Colors.red,
    'green': Colors.green,
    'yellow': Colors.yellow,
    'purple': Colors.purple,
    'teal': Colors.teal,
    'orange': Colors.orange,
  };

  Color? selectedColor;

  void _setColor(String colorName, Color color) async {
    final SharedPreferences preferencesTheme =
        await SharedPreferences.getInstance();

    await preferencesTheme.setString('color', colorName);

    setState(() {
      selectedColor = color;
    });
  }

  void _getColor() async {
    SharedPreferences userPreferences = await SharedPreferences.getInstance();
    String? colorName = userPreferences.getString('cor');
    setState(() {
      selectedColor = colors[colorName];
    });
  }

  @override
  void initState() {
    _getColor();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: selectedColor ?? Colors.black,

        title: Text(
          widget.title,
          style: TextStyle(color: Color.fromARGB(0, 22, 133, 127)),
        ),
      ),
      body: setColor(context),
    );
  }

  Center setColor(BuildContext context) {
    return Center(
      child: IconButton(
        icon: const Icon(Icons.coffee_rounded),
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const Loginpage()),
          );
        },
      ),
    );
  }
}
