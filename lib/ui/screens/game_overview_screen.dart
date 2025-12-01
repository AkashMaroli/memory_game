import 'package:flutter/material.dart';

class GameOverviewScreen extends StatefulWidget {
  GameOverviewScreen();

  @override
  State<GameOverviewScreen> createState() => _GameOverviewScreenState();
}

class _GameOverviewScreenState extends State<GameOverviewScreen> {
  @override
  Widget build(BuildContext context) {
    // TODO: implement build
    return Scaffold(
      body: Center(
        child: Column(children: [
          Text(' Mind game')
        ],),
      ),
    );
  }
}
