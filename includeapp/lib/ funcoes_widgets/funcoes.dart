//Funcoes
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart';

enum TemaModo { claro, escuro, altoContraste }

TemaModo temaAtual = TemaModo.claro;

Color background = const Color(0xFFFFFFFF);
Color backgroundJogos1 = const Color(0xFFF5F7FA);
Color backgroundJogos2 = const Color(0xFFE4E9F2);
Color corBotaoJogos = Colors.blueAccent;
Color corTextoBotao = Colors.white;
Color appbar = const Color(0xFF2563EB);
Color buttomNavigatorBar = const Color(0xFFFFFFFF);
Color linhaBorder = Colors.black;
Color textGeral = Colors.black;
Color textoButtomNavigatorBar = Colors.black;
Color textoTelaInicial = Colors.black;

// Avisa o App quando as cores mudam
final ValueNotifier<int> temaNotifier = ValueNotifier(0);

void aplicarTema(TemaModo modo) {
  switch (modo) {
    case TemaModo.claro:
      background = const Color(0xFFFFFFFF);
      backgroundJogos1 = Color(0xFFF5F7FA);
      backgroundJogos2 = Color(0xFFE4E9F2);
      corBotaoJogos = Colors.blueAccent;
      corTextoBotao = Colors.white;
      appbar = const Color(0xFF2563EB);
      buttomNavigatorBar = const Color(0xFFFFFFFF);
      linhaBorder = Colors.black;
      textoButtomNavigatorBar = Colors.black;
      textoTelaInicial = Colors.black;
      break;

    case TemaModo.escuro:
      background = const Color(0xFF0F172A);
      backgroundJogos1 = Color(0xFF1E293B);
      backgroundJogos2 = Color(0xFF334155);
      corBotaoJogos = Colors.blueAccent;
      corTextoBotao = Colors.white;
      appbar = const Color(0xFF1E293B);
      buttomNavigatorBar = const Color(0xFF1E293B);
      linhaBorder = const Color(0xFFFFFFFF);
      textoButtomNavigatorBar = const Color(0xFFFFFFFF);
      textoTelaInicial = Colors.white;
      break;

    case TemaModo.altoContraste:
      // Padrão WCAG AAA: preto puro + amarelo
      background = const Color(0xFF000000);
      backgroundJogos1 = Color(0xFF1A1A1A);
      backgroundJogos2 = Color(0xFF1A1A1A);
      corBotaoJogos = Color(0xFF1A1A1A);
      corTextoBotao = Colors.white;
      appbar = Color(0xFF1A1A1A);
      buttomNavigatorBar = const Color(0xFF1A1A1A);
      linhaBorder = const Color(0xFFFFFF00);
      textoButtomNavigatorBar = const Color(0xFFFFFF00);
      textoTelaInicial = Colors.white;
      break;
  }

  temaAtual = modo;
  temaNotifier.value++; // dispara rebuild
}

void trocarCores() {
  final proximo = TemaModo
      .values[(temaAtual.index + 1) % TemaModo.values.length];
  aplicarTema(proximo);
}


void alternarAltoContraste() {
  if (temaAtual == TemaModo.altoContraste) {
    aplicarTema(TemaModo.claro);
  } else {
    aplicarTema(TemaModo.altoContraste);
  }
}
//Acerto
void acerto(BuildContext context, Widget Function(BuildContext) navegar) {
  encerrarVoz();
  Navigator.push(context, MaterialPageRoute(builder: navegar));
}

Future<void> nivelTerminou(int nivel) async {
  final user = FirebaseAuth.instance.currentUser;
  if (user == null) return;

  try {
    final docRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid);

    final doc = await docRef.get();
    final int nivelAtual = (doc.data()?['nivel'] ?? 1) as int;
    final int novoNivel = nivel + 1;

    if (novoNivel > nivelAtual) {
      await docRef.update({'nivel': novoNivel});
      print("Nível $nivel concluído. Avançou para $novoNivel.");
    } else {
      print("Nível $nivel rejogado. Mantido no nível $nivelAtual.");
    }
  } catch (erro) {
    print("Erro ao atualizar o nível $nivel: $erro");
  }
}