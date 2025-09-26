import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsPage extends StatefulWidget {
  final void Function(Color) onColorChanged;
  const SettingsPage({super.key, required this.onColorChanged});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  Color _selectedColor = const Color(0xFF030330);

  @override
  void initState() {
    super.initState();
    _loadColor();
  }

  Future<void> _loadColor() async {
    final prefs = await SharedPreferences.getInstance();
    final value = prefs.getInt('themeColor');
    if (value != null) {
      setState(() => _selectedColor = Color(value));
    }
  }

  Future<void> _saveColor(Color color) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('themeColor', color.value);
    setState(() => _selectedColor = color);

    widget.onColorChanged(color);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 229, 231),
      appBar: AppBar(
        title: const Text(
          "Configurações",
          style: TextStyle(color: Colors.white),
        ),
     backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 6),
              const Text(
                "Configurações de preferências visuais do APP",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 20),
              Column(
                children: [
                  _colorButton(Colors.blue, "Azul"),
                  const SizedBox(height: 5),
                  _colorButton(Colors.deepPurple, "Roxo"),
                  const SizedBox(height: 5),
                  _colorButton(Colors.lightBlue, "Azul Claro"),
                  const SizedBox(height: 5),
                  _colorButton(Colors.blueGrey, "Azul Acinzentado"),
                ],
              ),
              const SizedBox(height: 20),
           
            ],
          ),
        ),
      ),
    );
  }

  Widget _colorButton(Color color, String name) {
    return ElevatedButton(
      onPressed: () => _saveColor(color),
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: const Size(double.infinity, 50),
      ),
      child: Text(
        name,
        style: const TextStyle(color: Colors.white),
      ),
    );
  }
}
