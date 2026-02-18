import 'package:flutter/material.dart';
import 'package:memory_game/routes/app_routes.dart';
import 'package:memory_game/ui/screens/game_overview_screen.dart';
import 'package:memory_game/ui/screens/game_playing_screen.dart';
import 'package:memory_game/viewmodel/view_model.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
  create: (_) => GameProvider(["🍎","🚗","🐶","⚽","🎧","📚"]),
  child: MaterialApp(home: GameOverviewScreen(),
   routes:{ AppRoutes.playingScr:(_)=> GamePlayingScreen()},
   debugShowCheckedModeBanner: false,
  ),


     
    );
  }
}


