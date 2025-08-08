import 'package:flutter/material.dart';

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
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepOrange ),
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
    'orange': Colors.orange
  };

  Color? selectedColor;

void _setColor(String colorName,
   Color color) {
 setState(() {
   selectedColor = color;
 });
}



  @override
  Widget build(BuildContext context) {
    
    return Scaffold(
      appBar: AppBar(
       
        backgroundColor: selectedColor ??
   Colors.black,

        title: Text(widget.title, style: TextStyle(color: Color.fromARGB(0, 22, 133, 127))),
      ),
      body: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
         for (var entry in colors.entries)
              Container(
                margin: const EdgeInsets.all(20),
                width: 60,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: entry.value,
                    minimumSize: const Size(300, 60),
                  ),
                  child: Text(entry.key),
                  onPressed: () => _setColor(
                      entry.key, entry.value),
                ),
     ), 
          ],
        ),
      ),
    );
  }
}
