import 'package:flame/components.dart';
import 'package:flame/events.dart';
import 'package:flame/flame.dart';
import 'package:flame/game.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

// The main entry point for the application.
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Flame.device.setLandscape();
  // Set the app to landscape mode.
  runApp(GameWidget(game: CarGame()));
}

// The main game class. It handles the game loop, input, and components.
class CarGame extends FlameGame with HasKeyboardHandlerComponents {
  late Car car;

  @override
  Future<void> onLoad() async {
    await super.onLoad();

    // The wheel radius is set here and passed to the car.
    final double wheelRadius = 20;

    // The car is initialized with a size, wheel radius, and position.
    car = Car(size: Vector2(120, 60), wheelRadius: wheelRadius)
      ..position = Vector2(size.x / 2, size.y / 2)
      ..anchor = Anchor.center;
    add(car);
  }
}

// A component that represents the car.
// A component that represents the car.
class Car extends PositionComponent with KeyboardHandler {
  // Constants for the car's physics.
  final double accelerationRate = 200; // pixels/sec^2
  final double brakingRate = 400; // pixels/sec^2
  final double frictionRate = 100; // pixels/sec^2
  final double maxSpeed = 300; // pixels/sec

  // Physics properties.
  Vector2 velocity = Vector2.zero();
  double acceleration = 0;
  final double wheelRadius;

  // The components that make up the car.
  late RectangleComponent body;
  late Wheel frontWheel;
  late Wheel rearWheel;

  // Constructor for the Car. It requires a size and the wheel radius.
  Car({required this.wheelRadius, super.size}) {
    // Car body (a simple colored rectangle).
    body = RectangleComponent(
      size: Vector2(size.x, size.y / 2),
      position: Vector2(0, size.y / 4),
      paint: Paint()..color = const Color(0xFF4285F4),
    );

    // Wheels are initialized with the given radius.
    frontWheel = Wheel(wheelRadius);
    rearWheel = Wheel(wheelRadius);

    // Add all the components to the Car.
    add(body);
    // Position the wheels relative to the car's body.
    // The wheels are positioned at the bottom of the body.
    add(frontWheel..position = Vector2(size.x * 0.75, size.y / 2));
    add(rearWheel..position = Vector2(size.x * 0.25, size.y / 2));
  }

  @override
  void update(double dt) {
    super.update(dt);

    // Apply acceleration to the velocity.
    velocity.x += acceleration * dt;

    // Apply friction when the car is not accelerating.
    if (acceleration == 0) {
      if (velocity.x.abs() > 0) {
        double frictionDirection = velocity.x.sign;
        velocity.x -= frictionDirection * frictionRate * dt;
        // Prevent velocity from overshooting zero.
        if (velocity.x.sign != frictionDirection) {
          velocity.x = 0;
        }
      }
    }

    // Clamp the speed to the maximum speed.
    velocity.x = velocity.x.clamp(-maxSpeed, maxSpeed);

    // Move the car horizontally based on the current velocity.
    position.x += velocity.x * dt;

    // Calculate the rotation speed for the wheels based on the car's speed and wheel radius.
    // The sign of the velocity determines the direction of rotation.
    double rotationSpeed = (velocity.x / wheelRadius); // radians/sec
    frontWheel.rotationSpeed = rotationSpeed;
    rearWheel.rotationSpeed = rotationSpeed;
  }

  @override
  bool onKeyEvent(KeyEvent event, Set<LogicalKeyboardKey> keysPressed) {
    if (keysPressed.contains(LogicalKeyboardKey.arrowRight)) {
      acceleration = accelerationRate;
    } else if (keysPressed.contains(LogicalKeyboardKey.arrowLeft)) {
      acceleration = -accelerationRate;
    } else {
      // No keys pressed, apply friction to slow down.
      acceleration = 0;
    }
    return true;
  }
}

// The Wheel component, which extends CircleComponent.
// This is the most efficient way to create a colored circular wheel.
// The Wheel component, which extends CircleComponent.
// This is the most efficient way to create a colored circular wheel.
class Wheel extends CircleComponent {
  double rotationSpeed = 0; // radians per second

  // Constructor
  Wheel(double radius)
    // Call the super constructor with the radius and other properties.
    : super(
        radius: radius,
        anchor: Anchor.center,
        paint: Paint()..color = const Color.fromARGB(255, 251, 250, 250),
      ) {
    // A small black circle to act as a spoke on the wheel for visual rotation.
    // It is positioned relative to the center of the wheel.
    final spoke = CircleComponent(
      radius: radius / 6,
      anchor: Anchor.center,
      paint: Paint()..color = const Color.fromARGB(255, 228, 8, 8),
    );
    add(spoke..position = Vector2(0, -radius / 2));
  }

  @override
  void update(double dt) {
    super.update(dt);
    // Add the rotation speed to the angle on each update tick, making the wheel spin.
    angle += rotationSpeed * dt;
  }
}
