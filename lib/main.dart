import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'game/my_game.dart';

void main() {
  runApp(const DeveloperJumpApp());
}

class DeveloperJumpApp extends StatelessWidget {
  const DeveloperJumpApp({super.key});

  @override
  Widget build(BuildContext context) {
    final game = MyGame();

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        body: GameWidget(
          game: game,
          overlayBuilderMap: {
            'MainMenu': (context, MyGame game) {
              return MainMenu(game: game);
            },
            'GameOverMenu': (context, MyGame game) {
              return GameOverMenu(game: game);
            },
          },
          initialActiveOverlays: const ['MainMenu'],
        ),
      ),
    );
  }
}

class MainMenu extends StatelessWidget {
  final MyGame game;
  const MainMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black87,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              "DEVELOPER JUMP",
              style: TextStyle(
                fontSize: 36,
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () {
                game.startGame();
              },
              child: const Text("Начать игру✔️"),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                SystemNavigator.pop();
              },
              child: const Text("Выйти✖️"),
            ),
          ],
        ),
      ),
    );
  }
}

class GameOverMenu extends StatelessWidget {
  final MyGame game;
  const GameOverMenu({super.key, required this.game});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black54,
      child: Center(
        child: Container(
          padding: const EdgeInsets.all(20),
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (game.isNewRecord)
                const Text(
                  "🏆NEW RECORD!🏆",
                  style: TextStyle(
                    fontSize: 26,
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              const SizedBox(height: 10),
              const Text(
                "Продолжить игру?",
                style: TextStyle(fontSize: 22),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  game.restartGame();
                },
                child: const Text("Да"),
              ),
              ElevatedButton(
                onPressed: () {
                 game.goToMainMenu();
                },
                child: const Text("Нет"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}