# flutter_application_1

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.


STATELESS 


STATEFULL


Navegação - no min 4 páginas - consumir API - firebase 

flutter dev tools 


Código com o gatito 


import 'package:flutter/material.dart';

class Loginpage extends StatefulWidget {
  const Loginpage({super.key});

  @override
  State<Loginpage> createState() => _LoginpageState();
}

class _LoginpageState extends State<Loginpage> {
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      appBar: AppBar(

        title: Text(
          'Gatito',
          style: TextStyle(color: Color.fromARGB(0, 22, 133, 127)),
        ),
      ),
      body: SingleChildScrollView(
        child: Image.network(
          'https://marketplace.canva.com/MADAUzWiF5E/1/thumbnail_large-1/canva-kitten-MADAUzWiF5E.jpg',
          loadingBuilder: (context, child, loadingProgress) {
            if (loadingProgress == null) return child;
            return CircularProgressIndicator();
          },
          errorBuilder: (context, error, stackTrace) {
            return Icon(Icons.error);
          },
        ),

      ),
     
    );
  }
}



-----------------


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
                
VERRRR O MOCK API