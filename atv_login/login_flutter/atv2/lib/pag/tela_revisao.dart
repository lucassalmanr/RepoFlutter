import 'package:flutter/material.dart';
import 'package:atv2/pag/tela_detalhes.dart';

class pagina_inicial extends StatefulWidget {
  @override
  State<pagina_inicial> createState() => _login();
}

class _login extends State<pagina_inicial> {
  final TextEditingController nomeController = TextEditingController();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController senhaController = TextEditingController();
  final TextEditingController confirmarController = TextEditingController();
  String email = "";
  String senha = "";
  String confirmar = "";
  String nome = "";
  String mensagem = "";

  bool emailValido(String email) {
    final regex = RegExp(r'^[^@]+@[^@]+\.[^@]+');

    return regex.hasMatch(email);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Cadastro"), centerTitle: true),
      body: Container(
        child: Center(
          child: Column(
            children: [
              Icon(Icons.access_alarm),
              Text("Criar Conta"),
              Container(height: 20),
              SizedBox(
                width: 200,
                child: Column(
                  children: [
                    Text("Email"),
                    TextField(controller: emailController),
                    Text("Nome"),
                    TextField(controller: nomeController),
                    Text("Senha"),
                    TextField(controller: senhaController),
                    Text("Confirmar Senha"),
                    TextField(controller: confirmarController),
                  ],
                ),
              ),
              ElevatedButton(
                onPressed: () {
                  setState(() {
                    email = emailController.text;
                    nome = nomeController.text;
                    senha = senhaController.text;
                    confirmar = confirmarController.text;

                    if (email == "") {
                      mensagem = "Digite um email";
                    } else if (nome == "") {
                      mensagem = "Digite um nome";
                    } else if (senha == "") {
                      mensagem = "Digite uma senha";
                    } else if (senha.length <= 6) {
                      mensagem = "Digite uma senha com mais de 6 digitos";
                    } else if (confirmar == "") {
                      mensagem = "Digite uma confirmação de senha";
                    } else if (senha != confirmar) {
                      mensagem = "A senha e a confirmação diferem";
                    } else {
                      mensagem = "Cadastro realizado com sucesso ";
                    }
                  });
                },
                child: const Text("cadastrar"),
              ),
              Container(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => pagina_inicial2()),
                  );
                },
                child: const Text("Voltar para login"),
              ),
              Container(child: Text(mensagem)),
            ],
          ),
        ),
      ),
    );
  }
}
