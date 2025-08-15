import 'package:flutter/material.dart';

class Configurationpage extends StatefulWidget {
  const Configurationpage({super.key});

  @override
  State<Configurationpage> createState() => _ConfigurationpageState();
}

class _ConfigurationpageState extends State<Configurationpage> {
  

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Configurações'),
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
      ),
      // body: SingleChildScrollView(child: ,),
    );
  }
}
