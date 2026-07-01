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
      home: TeladDesign3(),
    );
  }
}

class TeladDesign3 extends StatefulWidget {
  @override
  State<TeladDesign3> createState() => _TeladDesignState();
}

class _TeladDesignState extends State<TeladDesign3>{
  @override
  Widget build(BuildContext context)
  {
    return Scaffold(
      appBar: AppBar(
        title: const Text("pag3"),
        centerTitle: true,

      ),
      body: ListView(
        children: [
          imagem('https://images.tcdn.com.br/img/img_prod/727032/boneco_bob_minions_679_1_20200703103139.jpg',)
      ],),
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