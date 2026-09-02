//import 'dart:ffi';

import 'package:flutter/material.dart';
import 'package:flutter_application_3/janela1.dart';
import 'package:flutter_application_3/janela2.dart';

void main() {
  runApp(
    Controle(),
  );
}

class Controle extends StatefulWidget {
  const Controle({super.key});

  @override
  State<Controle> createState() => _ControleState();
}

class _ControleState extends State<Controle> {
  //Widget? atual;

  var janela = 'um';

  void muda() {
    setState(() {
      //atual = Janela2();
      janela = 'dois';
    });
  }

  @override
  Widget build(BuildContext context) {
    Widget atual = Janela1(muda);

    if (janela == 'um') {
      atual = Janela1(muda);
    } else {
      atual = const Janela2();
    }

    return MaterialApp(
      home: atual,
    );
  }
}
