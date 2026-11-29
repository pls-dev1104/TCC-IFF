//Funcoes
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart';

//==
Color background = Color(0xFFFFFFFF);
Color appbar = Color(0xFF2563EB);
Color buttomNavigatorBar = Color(0xFFFFFFFF);
Color linhaBorder = Colors.black;
Color textoButtomNavigatorBar = Colors.black;
Color textoTelaInicial = Colors.black;


// Avisa o App quando as cores mudam (para ele se reconstruir)
final ValueNotifier<int> temaNotifier = ValueNotifier(0);

// Função que altera as duas cores
void trocarCores() {
  background = background == Color(0xFFFFFFFF) ? Color(0xFF0F172A) : Color(0xFFFFFFFF);
  appbar = appbar == Color(0xFF2563EB) ? Color(0xFF1E293B) : Color(0xFF2563EB);
  buttomNavigatorBar = buttomNavigatorBar == Color(0xFFFFFFFF) ? Color(0xFF1E293B) : Color(0xFFFFFFFF);
  linhaBorder = linhaBorder == Colors.black ? Color(0xFFFFFFFF) : Colors.black;
  textoButtomNavigatorBar = textoButtomNavigatorBar == Colors.black ? Color(0xFFFFFFFF) : Colors.black;
  textoTelaInicial = textoTelaInicial == Colors.black ? Color(0xFFFFFFFF) : Colors.black;
  temaNotifier.value++; // dispara o rebuild do App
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