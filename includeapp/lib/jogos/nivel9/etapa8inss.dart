import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:includeapp/%20funcoes_widgets/funcoes.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart';
import 'package:includeapp/jogos/nivel10/etapa1bancos.dart';
 
class Etapa8Inss extends StatefulWidget {
 
  const Etapa8Inss({super.key});
 
  @override
  State<Etapa8Inss> createState() => _Etapa8Inss();
}
 
class _Etapa8Inss extends State<Etapa8Inss> {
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
 
  late final String imagem = supabase.storage.from('imagens_jogos').getPublicUrl('inss/8INSS.png');
  final pergunta = "Onde eu aperto para sair do Meu INSS com segurança?";
  final opcao1 = Text("Ajuda", style: TextStyle(fontSize: 20),);
  final opcao2 = Text("Notificação", style: TextStyle(fontSize: 14),);
  final opcao3 = Text("Sair do Meu INSS", style: TextStyle(fontSize: 15),);
  final opcao4 = Text("Tamanho da Fonte", style: TextStyle(fontSize: 15),);
 
  void somAcerto() async {
    nivelTerminou(9);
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
      appBar: appBarWidgetMiniJogo(context, "Fase 8", etapaAtual: 8, totalEtapas: 8),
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
 
              return padronizacaoJogo(context, imagem, pergunta, (context) => fimdoquiz(context, 9, (context) => Etapa1Bancos()), imagemTela, cacheImagemTela, telaPC, botao1, botao2, botao3, botao4, escolhaCerta1, escolhaCerta2, escolhaCerta3, escolhaCerta4, somAcerto, somErro, erro1, erro2, erro3, erro4, opcao1, opcao2, opcao3, opcao4);
            },
          ),
        )
      ), 
    );
  }
}