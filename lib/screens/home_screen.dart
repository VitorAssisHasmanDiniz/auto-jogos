import 'package:auto_jogos/assets/variables.dart';
import 'package:auto_jogos/functions/gerar_mega_sena.dart';
import 'package:auto_jogos/functions/screen_size.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: colorMainGrey,
        title: Text(
          "Simulador de Jogos",
          style: TextStyle(
            fontFamily: 'Times New Roman',
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            onPressed: () {
              print("teste");
            },
            icon: Image.asset('images/version.png'),
          ),
        ],
      ),
      body: SizedBox(
        height: getScreenHeight(context),
        width: getScreenWidth(context),
        child: Container(
          color: colorMainGrey,
          child: Column(
            children: [
              Expanded(
                child: ListView.builder(
                  itemCount: imageList.length,
                  itemBuilder: (context, index) {
                    return SizedBox(
                      height: getScreenHeight(context) / 4,
                      width: getScreenWidth(context) / 0.8,
                      child: IconButton(
                        onPressed: () {
                          print(
                            gerarJogos(
                              intList[index],
                              generateList[index],
                              [],
                            ),
                          );
                        },
                        icon: Image.asset(
                          imageList[index],
                          fit: BoxFit.fitWidth,
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
