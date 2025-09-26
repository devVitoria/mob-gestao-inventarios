import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/user.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:flutter_application_1/services/user/index.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _formRegister = GlobalKey<FormState>();
  final _nameUser = TextEditingController();
  final _pwdUser = TextEditingController();
  final _confPwdUser = TextEditingController();
  final _userService = UserService();

  void _registerUser() async {
    try {
      if (_nameUser.text.isEmpty ||
          _pwdUser.text.isEmpty ||
          _confPwdUser.text.isEmpty) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            duration: Duration(seconds: 10),
            backgroundColor: Colors.red,
            content: Text("Informações não estão completas"),
          ),
        );
        return;
      }

      if (_pwdUser.text != _confPwdUser.text) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            duration: Duration(seconds: 10),
            backgroundColor: Colors.red,
            content: Text("As senhas não coincidem"),
          ),
        );
        return;
      }

      final userInUse = await _userService.getUserByName(
        _nameUser.text.trim(),
      );
      if (userInUse != "Not found") {
        print(userInUse);
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            duration: Duration(seconds: 10),
            backgroundColor: Colors.red,
            content: Text("Nome de usuário já está em uso"),
          ),
        );
        return;
      }

      await _userService.register(
        User(name: _nameUser.text.trim(), password: _pwdUser.text.trim()),
      );

      Navigator.pushReplacementNamed(context, Routes.login);
    } catch (e) {
      print("ERRO no cadastro: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: const Duration(seconds: 10),
          backgroundColor: Colors.red,
          content: Text("Erro ao registrar: $e"),
        ),
      );
    }
  }

  void _goToLogin() {
    Navigator.pushReplacementNamed(context, Routes.login);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 229, 231),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  Form(
                    key: _formRegister,
                    child: Column(
                      children: [
                        const Text(
                          "Cadastro de usuário",
                          style: TextStyle(
                            color: Color.fromARGB(255, 3, 3, 48),
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 24),

                        TextFormField(
                          controller: _nameUser,
                          decoration: const InputDecoration(
                            labelText: "Nome de usuário",
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        TextFormField(
                          controller: _pwdUser,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: "Senha",
                            prefixIcon: Icon(Icons.lock),
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),

                        TextFormField(
                          controller: _confPwdUser,
                          obscureText: true,
                          decoration: const InputDecoration(
                            labelText: "Confirme sua senha",
                            prefixIcon: Icon(Icons.lock_outline),
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 24),

                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: _registerUser,
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                const Color.fromARGB(255, 76, 117, 136),
                              ),
                            ),
                            child: const Text(
                              "Cadastrar",
                              style: TextStyle(color: Colors.white),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),

                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Text("Já possui uma conta?"),
                            TextButton(
                              onPressed: _goToLogin,
                              child: const Text("Clique aqui."),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
