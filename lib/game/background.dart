import 'package:flame/components.dart';
import 'my_game.dart';

class Background extends SpriteComponent
    with HasGameRef<MyGame> {

  @override
  Future<void> onLoad() async {
    sprite = await gameRef.loadSprite('background.png');
    size = gameRef.size;
    position = Vector2.zero();
  }
}