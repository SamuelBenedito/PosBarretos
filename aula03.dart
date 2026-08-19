import 'dart:math';

import 'package:flutter/material.dart';

void main() {
  runApp(NovaApp());
}

class NovaApp extends StatefulWidget {
  const NovaApp({super.key});

  @override
  State<NovaApp> createState() => _NovaAppState();
}

class _NovaAppState extends State<NovaApp> {
  int x = Random().nextInt(5) + 1;
  String mensagem = 'Escolha um número';

  void verificar(int numero) {
    setState(() {
      if (numero == x) {
        mensagem = 'Acertou!';
      } else {
        mensagem = 'Errou!';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        body: Column(
          children: [
            Text(mensagem),
            ElevatedButton(
              onPressed: () {
                verificar(1);
              },
              child: Text('1'),
            ),
            ElevatedButton(
              onPressed: () {
                verificar(2);
              },
              child: Text('2'),
            ),
            ElevatedButton(
              onPressed: () {
                verificar(3);
              },
              child: Text('3'),
            ),
            ElevatedButton(
              onPressed: () {
                verificar(4);
              },
              child: Text('4'),
            ),
            ElevatedButton(
              onPressed: () {
                verificar(5);
              },
              child: Text('5'),
            ),
          ],
        ),
      ),
    );
  }
}
