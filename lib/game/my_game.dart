import 'package:flame/game.dart';
import 'package:flame/input.dart';
import 'package:flame/components.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'player.dart';
import 'obstacle_pair.dart';
import 'background.dart';

class MyGame extends FlameGame
    with TapDetector, HasCollisionDetection {

  late Player player;

  int score = 0;
  int bestScore = 0;
  bool isNewRecord = false;

  late TextComponent scoreText;
  late TextComponent bestScoreText;

  bool gameStarted = false;

  @override
  Future<void> onLoad() async {
    await loadBestScore();
    pauseEngine(); // при запуске показываем меню
  }

  //----------------------------
  // Запуск игры-Start Game
  //----------------------------

  void startGame() {
    overlays.remove('MainMenu');

    for (final component in children.toList()) {
      component.removeFromParent();
    }

    score = 0;
    isNewRecord = false;

    _setupGame();

    resumeEngine();
    gameStarted = true;
  }

  void _setupGame() {
    add(Background());

    player = Player('player2.png');
    add(player);

    add(ObstaclePair());
    add(ObstaclePair()..position.x += 350);

    scoreText = TextComponent(
      text: 'Score: 0',
      position: Vector2(20, 20),
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 24,
          color: Colors.white,
        ),
      ),
    );

    bestScoreText = TextComponent(
      text: 'Best: $bestScore',
      position: Vector2(20, 50),
      textRenderer: TextPaint(
        style: const TextStyle(
          fontSize: 20,
          color: Colors.yellow,
        ),
      ),
    );

    add(scoreText);
    add(bestScoreText);
  }

  //----------------------------
  // Управление-Control
  //----------------------------

  @override
  void onTap() {
    if (gameStarted) {
      player.jump();
    }
  }

  @override
  void update(double dt) {
    super.update(dt);

    if (gameStarted) {
      scoreText.text = 'Score: $score';
      bestScoreText.text = 'Best: $bestScore';
    }
  }

  //----------------------------
  // Игра окончена-Game Over
  //----------------------------

  Future<void> gameOver() async {
    if (!gameStarted) return;

    isNewRecord = false;

    if (score > bestScore) {
      bestScore = score;
      isNewRecord = true;
      await saveBestScore();
    }

    gameStarted = false;

    pauseEngine();
    overlays.add('GameOverMenu');
  }

  // ----------------------------
  // Перезапуск-Restart
  // ----------------------------

  void goToMainMenu(){
    overlays.remove('GameOverMenu');
    for(final component in children.toList()){
      component.removeFromParent();
    }
    score = 0;
    isNewRecord = false;
    gameStarted = false;

    pauseEngine();
    overlays.add('MainMenu');
  }

  void restartGame() {
    overlays.remove('GameOverMenu');

    for (final component in children.toList()) {
      component.removeFromParent();
    }

    score = 0;
    isNewRecord = false;

    _setupGame();

    resumeEngine();
    gameStarted = true;
  }

  //----------------------------
  // Рекорд-Record
  //----------------------------

  Future<void> loadBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    bestScore = prefs.getInt('bestScore') ?? 0;
  }

  Future<void> saveBestScore() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('bestScore', bestScore);
  }
}