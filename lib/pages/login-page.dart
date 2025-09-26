import 'package:flutter/material.dart';
import 'package:flutter_application_1/model/user.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:flutter_application_1/services/user/index.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _pwdController = TextEditingController();
  final _userService = UserService();

  final _usuario = TextEditingController();

  void _doLogin() async {
    try {
      final userLogin = await _userService.login(
        User(
          name: _userController.text.trim(),
          password: _pwdController.text.trim(),
        ),
      );

      Navigator.pushReplacementNamed(
        context,
        Routes.home,
        arguments: {'user': userLogin},
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          duration: Duration(seconds: 10),
          backgroundColor: Colors.red,
          content: Text('Credenciais inválidas: ${e}'),
        ),
      );
    }
  }

  void _goToRegister() {
    Navigator.pushNamed(context, Routes.register);
  }



  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 227, 229, 231),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: EdgeInsets.all(24),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                children: [
                  Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        Text(
                          "Login",
                          style: TextStyle(
                            color: Color.fromARGB(255, 3, 3, 48),
                            fontSize: 20,
                          ),
                        ),
                        const SizedBox(height: 24),
                        TextFormField(
                          controller: _userController,
                          decoration: InputDecoration(
                            labelText: "Nome de usuário",
                            prefixIcon: Icon(Icons.person),
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextFormField(
                          controller: _pwdController,
                          decoration: InputDecoration(
                            labelText: "Senha",
                            prefixIcon: Icon(Icons.key),
                            border: OutlineInputBorder(),
                          ),
                        ),
                   
                        const SizedBox(height: 12),
                        SizedBox(
                          width: double.infinity,
                          height: 40,
                          child: ElevatedButton(
                            onPressed: () => _doLogin(),
                            child: Text(
                              "Entrar",
                              style: TextStyle(
                                color: Color.fromRGBO(255, 255, 255, 1),
                              ),
                            ),
                            style: ButtonStyle(
                              backgroundColor: MaterialStateProperty.all(
                                Color.fromARGB(255, 76, 117, 136),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text("Não possui uma conta?"),
                            TextButton(
                              onPressed: () => _goToRegister(),
                              child: Text("Clique aqui."),
                            ),
                            const SizedBox(height: 12),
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
