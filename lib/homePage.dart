import 'package:flutter/material.dart';
import 'package:flutter_application_1/ConfigurationPage.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('HOME PAGE')),
      body: SingleChildScrollView(
        child: IconButton(
          icon: const Icon(Icons.arrow_left),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const Configurationpage(),
              ),
            );
          },
        ),
      ),
    );
  }
}
