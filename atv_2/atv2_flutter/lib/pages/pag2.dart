import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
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
      home: TeladDesign2(),
    );
  }
}

class TeladDesign2 extends StatefulWidget {
  @override
  State<TeladDesign2> createState() => _TeladDesignState();
}

class _TeladDesignState extends State<TeladDesign2>{
   

  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: const Text("pag2"),
        centerTitle: true,

      ),
      body:  MyGrid()
  );
  }
  
}

class MyGrid extends StatelessWidget {
  MyGrid({super.key});

  final List<String> images = [
    '../assets/img/game1.jfif',
    '../assets/img/game9.png',
    '../assets/img/game3.png',
    '../assets/img/game4.jpg',
    '../assets/img/game5.jpg',
    '../assets/img/game6.jpg',
    '../assets/img/game7.jpg',
    '../assets/img/game8.jpg',
    
  ];

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      crossAxisCount: 2,

      children: List.generate(images.length, (index) {
        return Padding(
          padding: const EdgeInsets.all(8.0),

          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              color: Colors.grey[200],
            ),

            clipBehavior: Clip.hardEdge,

            child: Image.asset(
              images[index],
              fit: BoxFit.cover,
            ),
          ),
        );
      }),
    );
  }
}


class card extends StatelessWidget
{
  @override
  Widget build(BuildContext context) {
   
    return Card(
  elevation: 10.0, // Controla a intensidade da sombra
  shape: RoundedRectangleBorder(
    borderRadius: BorderRadius.circular(8.0), // Define os cantos arredondados
  ),
  margin: const EdgeInsets.all(16.0), // Espaçamento ao redor do card
  child: Padding(
    padding: const EdgeInsets.all(16.0), // Espaçamento interno do card
    child: Column(
      mainAxisSize: MainAxisSize.min, // Faz o card ajustar o tamanho ao conteúdo
      children: <Widget>[
        const ListTile(
          leading: Icon(Icons.album),
          title: Text('Título do Card'),
          subtitle: Text('Subtítulo ou descrição curta.'),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: <Widget>[
            TextButton(
              child: const Text('AÇÃO 1'),
              onPressed: () {
                // Lógica do botão
              },
            ),
            const SizedBox(width: 8),
            TextButton(
              child: const Text('AÇÃO 2'),
              onPressed: () {
                // Lógica do botão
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

class imagem extends StatelessWidget
{
  final String link;

  imagem(this.link);
  @override
  Widget build(BuildContext context) {
    return Image.network(link);
  }
}