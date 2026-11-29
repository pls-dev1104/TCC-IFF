import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:includeapp/%20funcoes_widgets/funcoes.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart';
import 'package:includeapp/configuracoes/perfil.dart';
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
import 'package:includeapp/principal/IA.dart';
import 'package:includeapp/principal/mini_jogos.dart';
import 'package:includeapp/principal/tutorial.dart';

class Inicial extends StatefulWidget {
  const Inicial({super.key});

  @override
  State<Inicial> createState() => _InicialState();
}

class _InicialState extends State<Inicial> {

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
      'subtitulo': 'Criar conta Google',
      'tela': const Etapa1Google(),
    },
    {
      'titulo': 'Nível 5',
      'subtitulo': 'Login Google/Pesquisar',
      'tela': const Etapa1LoginGoogle(),
    },
    {
      'titulo': 'Nível 6',
      'subtitulo': 'Usar Youtube',
      'tela': const Etapa1Youtube(),
    },
    {
      'titulo': 'Nível 7',
      'subtitulo': 'Instalação e desinstalação de apps',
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
      'subtitulo': 'Uber', 
      'tela': const Etapa1Uber()
    },
    {
      'titulo': 'Nível 12',
      'subtitulo': '(Extra), Segurança digital',
      'tela': const Etapa1Seguranca(),
    },
  ];

  int selecionado = 0;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      return const Scaffold(
        body: Center(child: Text("Nenhum usuário logado.")),
      );
    }

    final String nomeUsuario = user.displayName ?? "Usuário";     

    // Lista de páginas do BottomNavigationBar
    final List<Widget> paginas = [
      SingleChildScrollView(
        child: StreamBuilder<DocumentSnapshot>(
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

            var dados = snapshot.data!.data() as Map<String, dynamic>;
            int nivelUsuario = dados['nivel'] ?? 1;
            if (nivelUsuario < 1) nivelUsuario = 1;
            if (nivelUsuario > listaNiveis.length) {
              nivelUsuario = listaNiveis.length;
            }
            final infoNivelAtual = listaNiveis[nivelUsuario - 1];

            return Padding(
              padding: EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Olá, ${dados['nome']}!',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.w600,
                      color: textoTelaInicial,
                    ),
                  ),
                  Text(
                    'Vamos continuar aprendendo?',
                    style: TextStyle(fontSize: 16, color: Colors.grey),
                  ),

                  SizedBox(height: 24),

                  Text(
                    'Nível ${dados['nivel'] ?? 1} de ${listaNiveis.length}',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: textoTelaInicial,
                    ),
                  ),

                  SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: nivelUsuario / listaNiveis.length,
                    minHeight: 12,
                    borderRadius: BorderRadius.circular(10),
                    color: Color(0xFF2563EB),
                    backgroundColor: Colors.grey.withValues(alpha: 0.4),
                  ),

                  SizedBox(height: 32),

                  AnimatedSwitcher(
                    duration: Duration(milliseconds: 500),
                    child: GestureDetector(
                      key: ValueKey<int>(nivelUsuario),
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => infoNivelAtual['tela'],
                          ),
                        );
                      },
                      child: Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          color: appbar, 
                          borderRadius: BorderRadius.circular(28),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              infoNivelAtual['titulo'],
                              style: TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),

                            SizedBox(height: 6),

                            Text(
                              infoNivelAtual['subtitulo'],
                              style: TextStyle(fontSize: 19, color: Colors.white),
                            ),

                            SizedBox(height: 40),

                            Row(
                              children: [
                                Text(
                                  'Jogar',
                                  style: TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                ),
                                SizedBox(width: 8),
                                Icon(Icons.arrow_forward_rounded, color: Colors.white),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
      MiniJogos(),
      Tutorial(),
      Perfil(),
      IA(nomeUsuario: nomeUsuario),
    ];

    PreferredSizeWidget? appBarExibida;

    if (selecionado == 0) {
      appBarExibida = appBarWidget(context, "Inicial", nomeUsuario);
    } else {
      appBarExibida = null;
    }

    return Scaffold(
      appBar: appBarExibida,
      body: paginas[selecionado],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: buttomNavigatorBar,
        currentIndex: selecionado,
        selectedItemColor: textoButtomNavigatorBar,
        type: BottomNavigationBarType.fixed,
        onTap: (indice) {
          setState(() {
            selecionado = indice;
          });
        },
        items: [
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/svg/casa.svg", height: 26),
            label: "Inicial",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/svg/controle.svg", height: 26),
            label: "Jogos",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/svg/video.svg", height: 32),
            label: "Tutorial",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/svg/perfil.svg", height: 26),
            label: "Perfil",
          ),
          BottomNavigationBarItem(
            icon: SvgPicture.asset("assets/svg/robo.svg", height: 30),
            label: "Dúvidas?",
          ),
        ],
      ),
    );
  }
}

// Widget novo: o cartão grande do nível atual