// Make sure to import 'flame' and other necessary packages
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

// Assuming you have a Wheel class defined
class Wheel extends CircleComponent {
  Wheel(double radius) : super(radius: radius);
}

class Car extends PositionComponent {
  late RectangleComponent body;
  late Wheel frontWheel;
  late Wheel rearWheel;

  final double wheelRadius;

  Car({required this.wheelRadius, super.size}) {
    // Car body (simple colored rectangle)
    // Using a RectangleComponent is the correct way to create a colored shape.
    body = RectangleComponent(
      // Set the size directly in the constructor
      size: Vector2(size.x, size.y / 2),
      // Set the position directly in the constructor
      position: Vector2(0, size.y / 4),
      // Use the paint property to set the color
      paint: Paint()..color = const Color(0xFF4285F4),
    );

    // Initialize the wheels
    frontWheel = Wheel(wheelRadius);
    rearWheel = Wheel(wheelRadius);

    // Add all the components to the Car
    add(body);
    // Position the wheels relative to the car's size
    add(frontWheel..position = Vector2(size.x * 0.75, size.y / 2));
    add(rearWheel..position = Vector2(size.x * 0.25, size.y / 2));
  }
}
