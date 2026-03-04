import 'dart:math';
import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'package:flutter/material.dart';
import 'my_game.dart';

class ObstaclePair extends PositionComponent
    with HasGameRef<MyGame> {

  final double speed = 180;
  final double gapSize = 350; // Проход
  final double pipeWidth = 70;

  bool scored = false;

  @override
  Future<void> onLoad() async {
    final random = Random();
    final screenHeight = gameRef.size.y;

    // Гарантируем что проход не уходит за границы
    double minGapTop = 150;
    double maxGapTop = screenHeight - gapSize - 150;

    double gapTop = random.nextDouble() *
        (maxGapTop - minGapTop) +
        minGapTop;

    // Верхняя труба
    final topPipe = RectangleComponent(
      size: Vector2(pipeWidth, gapTop),
      paint: Paint()..color = Colors.red,
    );

    topPipe.add(RectangleHitbox());

    // Нижняя труба
    final bottomPipe = RectangleComponent(
      size: Vector2(
        pipeWidth,
        screenHeight - gapTop - gapSize,
      ),
      position: Vector2(0, gapTop + gapSize),
      paint: Paint()..color = Colors.red,
    );

    bottomPipe.add(RectangleHitbox());

    add(topPipe);
    add(bottomPipe);

    position = Vector2(gameRef.size.x, 0);
  }

  @override
  void update(double dt) {
    super.update(dt);

    position.x -= speed * dt;

    // Начисление очков один раз
    if (!scored && position.x < gameRef.player.position.x) {
      scored = true;
      gameRef.score += 10;
    }

    if (position.x + pipeWidth < 0) {
      removeFromParent();
      gameRef.add(ObstaclePair());
    }
  }
}