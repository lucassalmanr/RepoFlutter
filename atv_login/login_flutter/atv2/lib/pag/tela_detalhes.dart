import 'package:flutter/material.dart';
import 'package:atv2/pag/tela_revisao.dart';
import 'package:atv2/pag/tela_home.dart';
class pagina_inicial2 extends StatefulWidget {
  @override
  State<pagina_inicial2> createState() => _login2();
}

class _login2 extends State<pagina_inicial2> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  String email = "";
  String senha = "";
  String mensagem = "";

  bool emailValido(String email) {
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

    return regex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("login"), centerTitle: true),
      body: Container(
        child: Center(
          child: Column(
            children: [
              Icon(Icons.person),
              Text("Pagina de login"),
              Container(height: 20),
              SizedBox(
                width: 200,
                child: Column(
                  children: [
                    Text("Email"),
                    TextField(controller: emailController),
                    Text("Senha"),
                    TextField(controller: senhaController),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  email = emailController.text;
                  senha = senhaController.text;
                  setState(() {
                    if (email == "") {
                      mensagem = "Digite um email";
                    } else if (!emailValido(email)) {
                      mensagem = "Digite um email valido";
                    } else if (senha.isEmpty) {
                      mensagem = "Digite uma senha";
                    } else {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => home(),
                        ),
                      );
                    }
                  });
                },
                child: const Text("logar"),
              ),
              Container(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => pagina_inicial()),
                  );
                },
                child: const Text("Não tem login Cadastre-se"),
              ),
              Container(child: Text(mensagem)),
            ],
          ),
        ),
      ),
    );
  }
}
