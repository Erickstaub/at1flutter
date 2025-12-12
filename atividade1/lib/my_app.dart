import 'package:flutter/material.dart';
import 'package:atividade1/home-page.dart';
import 'package:atividade1/splash.dart';

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 101, 0, 0),
        ),
        useMaterial3: true,
      ),
      home: const HomePage(
        title: 'Lista de Pokémon',
      ), // 👈 Tela inicial definida40
      debugShowCheckedModeBanner: false, // opcional, remove o banner de debug
    );
  }
}
