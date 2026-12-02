import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:includeapp/jogos/nivel5/Etapa2LoginGoogle.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart';

class Etapa1LoginGoogle extends StatefulWidget {

  const Etapa1LoginGoogle({super.key});

  @override
  State<Etapa1LoginGoogle> createState() => _Etapa1LoginGoogle();
}

class _Etapa1LoginGoogle extends State<Etapa1LoginGoogle> {
  final AudioPlayer tocar = AudioPlayer();
  final supabase = Supabase.instance.client;

  bool botao1 = false;
  bool botao2 = false;
  bool botao3 = false;
  bool botao4 = false;

  bool escolhaCerta1 = false;
  bool escolhaCerta2 = false;
  bool escolhaCerta3 = true;
  bool escolhaCerta4 = false;

  late final String imagem = supabase.storage.from('imagens_jogos').getPublicUrl('login_google/1LG_3LG.jpg');
  final pergunta = "Onde devo colocar o e-mail da minha conta para realizar o login";
  final opcao1 = Text("Criar conta", style: TextStyle(fontSize: 18),);
  final opcao2 = Text("Google", style: TextStyle(fontSize: 20),);
  final opcao3 = Text("E-mail", style: TextStyle(fontSize: 20),);
  final opcao4 = Text("Avançar", style: TextStyle(fontSize: 20),);

  void somAcerto() async {
    await tocar.stop();
    await tocar.play(AssetSource("som/acerto.mp3"), mode: PlayerMode.lowLatency);
  }

  void somErro() async {
    await tocar.stop();
    await tocar.play(AssetSource("som/erro.mp3"), mode: PlayerMode.lowLatency);
  }

  void erro1() {
    setState(() {
      botao1 = true;
    });
  }

  void erro2() {
    setState(() {
      botao2 = true;
    });
  }

  void erro3() {
    setState(() {
      botao3 = true;
    });
  }

  void erro4() {
    setState(() {
      botao4 = true;
    });
  }

  @override
  void initState() {
    super.initState();
    AudioCache().load('som/acerto.mp3');
    AudioCache().load('som/erro.mp3');
  }

  @override
  void dispose() {
    tocar.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarWidgetMiniJogo(context, "Fase 1", etapaAtual: 1, totalEtapas: 5),
      body: Center(
        child: SingleChildScrollView(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final telaWidth = MediaQuery.of(context).size.width;

              final telaPC = telaWidth > 600;
              final double imagemTela;
              final int cacheImagemTela;

              if (telaPC) {
                imagemTela = telaWidth * 0.125;
                cacheImagemTela = 400;
              } else {
                imagemTela = telaWidth * 0.60;
                cacheImagemTela = 900;
              }

              return padronizacaoJogo(context, imagem, pergunta, (context) => Etapa2LoginGoogle(), imagemTela, cacheImagemTela, telaPC, botao1, botao2, botao3, botao4, escolhaCerta1, escolhaCerta2, escolhaCerta3, escolhaCerta4, somAcerto, somErro, erro1, erro2, erro3, erro4, opcao1, opcao2, opcao3, opcao4);
            },
          ),
        )
      ), 
    );
  }
}