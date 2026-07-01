import 'package:atv2/pag/tela_detalhes.dart';
import 'package:flutter/material.dart';
import 'package:atv2/pag/tela_revisao.dart';

class home extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Home"), centerTitle: true),
      body: Center(
        child: Column(
          children: [
            Text("Bem vindo"),
            Text("Login realizado com sucesso", style: TextStyle(fontSize: 12)),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => pagina_inicial2()),
                );
              },
              child: Text("Sair"),
            ),
          ],
        ),
      ),
    );
  }
}
