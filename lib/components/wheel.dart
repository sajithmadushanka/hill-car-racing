// Make sure to import 'flame' and other necessary packages
import 'package:flame/components.dart';
import 'package:flutter/material.dart';

// The Wheel class now extends CircleComponent
class Wheel extends CircleComponent {
  // Store the rotation speed
  double rotationSpeed = 0; // radians per second

  // Constructor
  Wheel(double radius)
      // Call the super constructor with the radius
      : super(
          radius: radius,
          // Set the anchor to the center of the component
          anchor: Anchor.center,
          // Use the paint property to set the color of the circle
          paint: Paint()..color = const Color(0xFF000000),
        );

  @override
  void update(double dt) {
    super.update(dt);
    // Add the rotation speed to the angle on each update tick
    angle += rotationSpeed * dt;
  }
}
