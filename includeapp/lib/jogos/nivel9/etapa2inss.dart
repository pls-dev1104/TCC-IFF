import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart';
import 'package:includeapp/jogos/nivel9/etapa3inss.dart';
 
class Etapa2Inss extends StatefulWidget {
 
  const Etapa2Inss({super.key});
 
  @override
  State<Etapa2Inss> createState() => _Etapa2Inss();
}
 
class _Etapa2Inss extends State<Etapa2Inss> {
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
 
  late final String imagem = supabase.storage.from('imagens_jogos').getPublicUrl('inss/2_5_7INSS.png');
  final pergunta = "Quero ver o extrato de pagamento do meu benefício. Onde eu aperto primeiro?";
  final opcao1 = Text("Novo Pedido", style: TextStyle(fontSize: 16),);
  final opcao2 = Text("Mais Serviços", style: TextStyle(fontSize: 16),);
  final opcao3 = Text("Extratos e\ncomprovante", style: TextStyle(fontSize: 12),);
  final opcao4 = Text("Consultar Benefício", style: TextStyle(fontSize: 15),);
 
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
      appBar: appBarWidgetMiniJogo(context, "Fase 2", etapaAtual: 2, totalEtapas: 8),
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
 
              return padronizacaoJogo(context, imagem, pergunta, (context) => Etapa3Inss(), imagemTela, cacheImagemTela, telaPC, botao1, botao2, botao3, botao4, escolhaCerta1, escolhaCerta2, escolhaCerta3, escolhaCerta4, somAcerto, somErro, erro1, erro2, erro3, erro4, opcao1, opcao2, opcao3, opcao4);
            },
          ),
        )
      ), 
    );
  }
}