import 'package:flutter/material.dart';
import 'cadastro_cep.dart';

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blueAccent.shade700,
          title: Text("Buscar CEP", style: TextStyle(color: Colors.white)),
        ),
        body: CadastroCep(),
      ),
    );
  }
}
