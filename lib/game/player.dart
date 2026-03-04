import 'package:flame/components.dart';
import 'package:flame/collisions.dart';
import 'my_game.dart';

class Player extends SpriteComponent
    with CollisionCallbacks, HasGameRef<MyGame> {

  final String imageName;
  double velocity = 0;
  final double gravity = 900;

  Player(this.imageName)
      : super(
    size: Vector2(70, 70),
    position: Vector2(100, 300),
  );

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite(imageName);
    add(RectangleHitbox());
  }

  @override
  void update(double dt) {
    super.update(dt);

    velocity += gravity * dt;
    position.y += velocity * dt;

    if (position.y > gameRef.size.y) {
      gameRef.gameOver();
    }
  }

  void jump() {
    velocity = -450;
  }

  @override
  void onCollisionStart(
      Set<Vector2> intersectionPoints,
      PositionComponent other) {
    gameRef.gameOver();
  }
}