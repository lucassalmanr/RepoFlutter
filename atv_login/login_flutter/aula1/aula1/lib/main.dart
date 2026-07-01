import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 102, 0, 255),
          secondary: const Color.fromARGB(255, 69, 72, 170),
        ),
      ),

      // Define qual tela será exibida primeiro.
      home: MeuApp(),
    );
  }
}

class TeladDesign extends StatefulWidget {
  @override
  State<TeladDesign> createState() => _TeladDesignState();
}

class _TeladDesignState extends State<TeladDesign> {
  String texto = 'Toque no botão para mudar este texto';

  void _mudarTexto() {
    setState(() {
      texto = texto == 'Toque no botão para mudar este texto'
          ? 'Texto alterado!'
          : 'Toque no botão para mudar este texto';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          texto,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 16),
        ElevatedButton(
          onPressed: _mudarTexto,
          child: const Text('Mudar texto'),
        ),
      ],
    );
  }
}

class MeuApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sense Life')),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  height: 350,
                  width: 350,
                  child: Image.network(
                    'https://m.media-amazon.com/images/I/612NIDd26EL._AC_UF1000,1000_QL80_.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Sense Life2',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Sense Life é um mangá brasileiro de ação e comédia, criado por @glitch_tellend, que acompanha Noa, um jovem depressivo e apático em busca do sentido da vida, e Calebe, um usuário de drogas caçado por uma recompensa de 20 milhões',
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 24),
                TeladDesign(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
