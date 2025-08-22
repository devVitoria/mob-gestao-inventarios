import 'package:flutter/material.dart';
import 'package:flutter_application_1/routes.dart';
import 'package:flutter_application_1/services/auth.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _formKey = GlobalKey<FormState>();
  final _userController = TextEditingController();
  final _pwdController = TextEditingController();

  void _doLogin() {
    final user = _userController.text.trim();
    final pwd = _pwdController.text.trim();
    final auth = Auth.authenticate(user, pwd);

    if(auth){
      Navigator.pushReplacementNamed(context, Routes.home, arguments: {'user':user});
    }
    else {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        duration: Duration(seconds: 30),
        content: Text('Usuário ou senha inválidos')));
    }
  }

  @override
  Widget build(BuildContext context) {
  final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(child: Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(24),
          child: ConstrainedBox(constraints: const BoxConstraints(maxWidth: 420),
          child: Column(
            children: [
              Image.asset('assets/logo.png'),
              const SizedBox(height: 24),
              Text("Bem Vindo a MOB III", style: theme.textTheme.headlineMedium,),
              const SizedBox(height: 12),
              Form(key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    controller: _userController,
                    decoration: InputDecoration(
                      labelText: "Usuário",
                      prefixIcon: Icon(Icons.person),
                      // prefixIconColor: Color()
                      border: OutlineInputBorder(),  
                    ),
                  ),
                  const SizedBox(height: 24),
                  TextFormField(
                    controller: _pwdController,
                    decoration: InputDecoration(
                      labelText: "Senha",
                      suffixIcon: Icon(Icons.key),
                      border: UnderlineInputBorder(),  
                    ),
                  ),
                  const SizedBox(height: 24),
                   SizedBox(
                    width: double.infinity,
                    height: 40,
                    child: ElevatedButton(onPressed: () => _doLogin(), child: Text("Entrar")),
                  )
                ],
              ),
              )
            ],
          ),
          ),
        ),
      )),
     
    );
  }
}