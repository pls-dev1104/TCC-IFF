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
  try {
    print("Nível $nivel terminou");
    await FirebaseFirestore.instance
                  .collection('users')
                  .doc(user!.uid)               
                  .update({
                  'nivel': nivel + 1, 
              });
  } catch (erro) {
    print("Erro ao atualizar o nível $nivel");
  }
}