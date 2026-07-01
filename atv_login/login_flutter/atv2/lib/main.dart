import 'package:atv2/pag/tela_revisao.dart';
import 'package:atv2/pag/tela_detalhes.dart';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/material.dart';

void main() { // onde o app começa
  runApp(
    DevicePreview(
      builder:(context) => MeuApp(),
    ),
  );
}

class MeuApp extends StatelessWidget{//estatico
  const MeuApp({super.key});//cria id para o flutter

@override
  Widget build(BuildContext context) {
    return MaterialApp(// configura o app
      debugShowCheckedModeBanner: false,

      theme: ThemeData(// o theme data so define o visual
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.blue,
          secondary: Colors.amber,
        ),
      ),

        home:  pagina_inicial2(), // chama a primeira tela

    );
    
  }

}