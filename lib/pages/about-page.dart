import 'package:flutter/material.dart';

class AboutPage extends StatefulWidget {
  const AboutPage({super.key});

  @override
  State<AboutPage> createState() => _AboutPageState();
}

class _AboutPageState extends State<AboutPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.background,
      appBar: AppBar(
        title: const Text(
          "Sobre - Gestão de inventários",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Theme.of(context).colorScheme.primary,
        centerTitle: true,
        bottom: PreferredSize(
          preferredSize: Size.zero,
          child: Text(
            "Sobre mim",
            style: TextStyle(color: Theme.of(context).colorScheme.onPrimary),
          ),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              radius: 80,
              backgroundColor: Theme.of(context).colorScheme.primary,
              child: ClipOval(
                child: Image.asset('assets/perfil.png', fit: BoxFit.contain),
              ),
            ),

            const SizedBox(height: 20),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Text(
                "Olá! Me chamo Vitória, curso o quarto semestre de Análise e Desenvolvimento de Sistema e desenvolvi esse aplicativo pensando no meu antigo trabalho, quando eu trabalhava na logística da Grazziotin e era Auxiliar de Inventário, lá a gente tinha ferramentas que usávamos para o trabalho, mas não eram tão objetivas porque seu objetivo não era unicamente facilitar o inventário, havia outros processos integrados, a ideia foi fazer algo mais focado no setor.",
                textAlign: TextAlign.justify,
              ),
            ),

            const SizedBox(height: 8),
            Text("Aplicativo de gestão de inventário - Versão 1.0.0"),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
