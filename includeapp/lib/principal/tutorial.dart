import 'package:flutter/material.dart';
import 'package:includeapp/%20funcoes_widgets/funcoes.dart';
import 'package:includeapp/%20funcoes_widgets/widgets.dart';
import 'package:youtube_player_iframe/youtube_player_iframe.dart';

class Tutorial extends StatefulWidget {
  const Tutorial({super.key});

  @override
  State<Tutorial> createState() => _TutorialState();
}

class _TutorialState extends State<Tutorial> {
  final List<List<String>> videos = [
    ["nO_XLgc0yTM", "Como jogar - Parte 1"],
    ["3UQoDHkNCVc", "Como jogar - Parte 2"],
    ["5ppDhQ2MHFk", "Como jogar - Parte 3"],
    ["MrXSojo8AdA", "Nível 1 - Chamadas e Contatos"],
    ["Ijm7llQC61o", "Nível 2 - Alarme"],
    ["jnPw8FsmWLY", "Nível 3 - Whatsapp"],
    ["NH5RW3jRnxM", "Nível 4 - Criar conta Google e pesquisa"],
    ["eMgcuAuAOtM", "Nível 5 - Login do Google"],
    ["_GVZJkWzQfA", "Nível 6 - Youtube"],
    ["omJJHB3CCO8", "Nível 7 - Instalação e desinstalação de apps"],
    ["A-n64bSuS7c", "Nível 8 - Conta Gov.br"],
    ["5ppDhQ2MHFk", "Nível 9 - INSS"],
    ["nO_XLgc0yTM", "Nível 10 - Bancos"],
    ["3UQoDHkNCVc", "Nível 11 - Corrida por aplicativo"],
    ["5ppDhQ2MHFk", "Nível 12 - Segurança digital"],
  ];
  late final List<YoutubePlayerController> guardadorDosVideos;

  @override
  void initState() {
    super.initState();
    guardadorDosVideos = videos
        .map((video) => YoutubePlayerController.fromVideoId(
          videoId: video[0],
          autoPlay: false,
          params: YoutubePlayerParams(
            showFullscreenButton: true,
            strictRelatedVideos: true
          )
        ))
        .toList();
  }

  @override
  void dispose() {
    for (final guardar in guardadorDosVideos) {
      guardar.close();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: appBarWidget(context, "Tutorial", ""),
      body: ClipRect(
        child: SingleChildScrollView(
          child: Column(
            children: [
              for (int i = 0; i < videos.length; i++)
                Padding(
                  padding: EdgeInsets.all(16),
                  child: Column(
                    children: [
                      Text(videos[i][1], style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: textGeral), ),
                      SizedBox(height: 8),
                      YoutubePlayer(controller: guardadorDosVideos[i]),
                    ],
                  ),
                ),
            ],
          ),
        ),
      )
    );
  }
}