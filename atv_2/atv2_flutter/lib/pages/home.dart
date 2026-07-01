import 'package:atv2/pages/pag2.dart';
import 'package:atv2/pages/pag3.dart';
import 'package:flutter/material.dart';
import 'package:flutter/material.dart';
import 'package:atv2/pages/pag4.dart';
import 'package:url_launcher/url_launcher.dart';

// Cria o objeto Uri com o link do Google
final Uri _url =
    Uri.parse('https://lucassalmanr.github.io/Portif-lio-em-Three.js/');

// Função assíncrona que valida e abre o link externo

class TeladDesign extends StatefulWidget {
  @override
  State<TeladDesign> createState() => _TeladDesignState();
}

class _TeladDesignState extends State<TeladDesign> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Teste"),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          card(TeladDesign2(), "jogos", Icons.sports_esports),
          card(TeladDesign4(), "pessoas", Icons.person),
          card(TeladDesign3(), "sla", Icons.public),
          modal()
        ],
      ),
    );
  }
}

class modal extends StatelessWidget {
  Future<void> _abrirGoogle() async {
    if (!await launchUrl(_url)) {
      throw Exception('Não foi possível abrir o link $_url');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 40,
      width: 100,
      child: ElevatedButton(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            builder: (context) {
              return Container(
                padding: const EdgeInsets.all(20),
                height: 200,
                width: 409,
                child: Column(
                  children: [
                    const Text(
                      'Modal inferior',
                      style: TextStyle(fontSize: 22),
                    ),
                    const Text('Esse modal aparece vindo de baixo.'),
                    ElevatedButton(
                      onPressed: () {
                        _abrirGoogle();
                      },
                      child: const Text('abrir repos'),
                    ),
                    ElevatedButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('Fechar'),
                    )
                  ],
                ),
              );
            },
          );
        },
        child: null,
      ),
    );
  }
}

class div extends StatelessWidget {
  final Widget texto;

  div(this.texto);
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 22),
      child: Column(
        children: [
          Text("Titulo"),
          ElevatedButton(
              onPressed: () {
                Navigator.push(
                    context, MaterialPageRoute(builder: (context) => texto));
              },
              child: Text("Testo"))
        ],
      ),
    );
  }
}

class card extends StatelessWidget {
  final IconData icone;
  final Widget pagina;
  final String txt1;
  card(this.pagina, this.txt1, this.icone);
  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10.0, // Controla a intensidade da sombra
      shape: RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(8.0), // Define os cantos arredondados
      ),
      margin: const EdgeInsets.all(16.0), // Espaçamento ao redor do card
      child: Padding(
        padding: const EdgeInsets.all(16.0), // Espaçamento interno do card
        child: Column(
          mainAxisSize:
              MainAxisSize.min, // Faz o card ajustar o tamanho ao conteúdo
          children: <Widget>[
            ListTile(
              leading: Icon(icone),
              title: Text(txt1),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: <Widget>[
                const SizedBox(width: 8),
                TextButton(
                  child: const Text('Mudar de Pag'),
                  onPressed: () {
                    Navigator.push(context,
                        MaterialPageRoute(builder: (context) => pagina));
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
