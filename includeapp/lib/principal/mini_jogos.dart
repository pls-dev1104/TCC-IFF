import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:includeapp/%20funcoes_widgets/funcoes.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart'; // Importa o arquivo de widgets
import 'package:includeapp/jogos/nivel1/etapa1Chamada.dart';
import 'package:includeapp/jogos/nivel10/etapa1bancos.dart';
import 'package:includeapp/jogos/nivel11/etapa1uber.dart';
import 'package:includeapp/jogos/nivel12/etapa1seguranca.dart';
import 'package:includeapp/jogos/nivel2/etapa1Alarme.dart';
import 'package:includeapp/jogos/nivel3/etapa1whatsapp.dart';
import 'package:includeapp/jogos/nivel4/etapa1google.dart';
import 'package:includeapp/jogos/nivel5/Etapa1LoginGoogle.dart';
import 'package:includeapp/jogos/nivel6/etapa1youtube.dart';
import 'package:includeapp/jogos/nivel7/etapa1apps.dart';
import 'package:includeapp/jogos/nivel8/etapa1gov.dart';
import 'package:includeapp/jogos/nivel9/etapa1inss.dart';

class MiniJogos extends StatefulWidget {
  const MiniJogos({super.key});

  @override
  State<MiniJogos> createState() => _MiniJogosState();
}

class _MiniJogosState extends State<MiniJogos> {
  final List<Map<String, dynamic>> listaNiveis = [
    {
      'titulo': 'Nível 1',
      'subtitulo': 'Chamadas e Contatos',
      'tela': const Etapa1Chamada(),
    },
    {
      'titulo': 'Nível 2', 
      'subtitulo': 'Alarme', 
      'tela': const Etapa1Alarme()},
    {
      'titulo': 'Nível 3',
      'subtitulo': 'Whatsapp',
      'tela': const Etapa1Whatsapp(),
    },
    {
      'titulo': 'Nível 4',
      'subtitulo': 'Criar conta Google e pesquisa',
      'tela': const Etapa1Google(),
    },
    {
      'titulo': 'Nível 5',
      'subtitulo': 'Login Google',
      'tela': const Etapa1LoginGoogle(),
    },
    {
      'titulo': 'Nível 6',
      'subtitulo': 'Usar Youtube',
      'tela': const Etapa1Youtube(),
    },
    {
      'titulo': 'Nível 7',
      'subtitulo': 'Instalar e desinstalar apps',
      'tela': const Etapa1Apps(),
    },
    {
      'titulo': 'Nível 8', 
      'subtitulo': 'GOV', 
      'tela': const Etapa1Gov()
    },
    {
      'titulo': 'Nível 9', 
      'subtitulo': 'INSS', 
      'tela': const Etapa1Inss()
    },
    {
      'titulo': 'Nível 10', 
      'subtitulo': 'Bancos', 
      'tela': const Etapa1Bancos()
    },
    {
      'titulo': 'Nível 11', 
      'subtitulo': 'Corrida por aplicativo', 
      'tela': const Etapa1Uber()
      },
    {
      'titulo': 'Nível 12',
      'subtitulo': 'Segurança',
      'tela': const Etapa1Seguranca(),
    },
  ];

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("Nenhum usuário logado.")),
      );
    }
    final String nomeUsuario = user.displayName ?? "Usuário";

    return Scaffold(
      appBar: appBarWidget(context, "Níveis", nomeUsuario),
      body: StreamBuilder<DocumentSnapshot>(
        stream: FirebaseFirestore.instance
            .collection('users')
            .doc(user.uid)
            .snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || !snapshot.data!.exists) {
            return const Center(
              child: Text("Dados do usuário não encontrados."),
            );
          }

          final dados = snapshot.data!.data() as Map<String, dynamic>;
          int nivelUsuario = (dados['nivel'] ?? 1) as int;
          if (nivelUsuario < 1) nivelUsuario = 1;
          if (nivelUsuario > listaNiveis.length) {
            nivelUsuario = listaNiveis.length;
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: linhaBorder),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Você pode rejogar os níveis até o Nível $nivelUsuario",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textoTelaInicial,
                    ),
                  ),
                  const SizedBox(height: 16),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate:
                        const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          mainAxisSpacing: 20,
                          crossAxisSpacing: 20,
                          childAspectRatio: 0.98,
                        ),                   
                    itemCount: listaNiveis.length,
                    itemBuilder: (context, index) {
                      final nivelAtual = listaNiveis[index];
                      final numeroNivel = index + 1;
                      final bloqueado = numeroNivel > nivelUsuario;

                      return BotaoNivel_MiniJogos(
                        titulo: nivelAtual['titulo'],
                        subtitulo: nivelAtual['subtitulo'],
                        bloqueado: bloqueado,
                        aoClicar: () {
                          if (bloqueado) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text(
                                  "Conclua os níveis anteriores para desbloquear este nível.",
                                ),
                                duration: Duration(seconds: 2),
                              ),
                            );
                            return;
                          }
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => nivelAtual['tela'],
                            ),
                          );
                          
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
