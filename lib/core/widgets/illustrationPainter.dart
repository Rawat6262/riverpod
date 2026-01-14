// illustration_painter.dart
//
// PURPOSE: This CustomPainter draws the stick figure celebration illustration
// that appears in the center of your congratulations screen.
//
// WHY WE USE CustomPainter:
// 1. To create custom graphics that aren't available as standard widgets
// 2. Better performance for complex drawings compared to stacking multiple widgets
// 3. Full control over how elements are drawn on the canvas
// 4. Creates scalable vector graphics that look sharp at any size

import 'dart:math';
import 'package:flutter/material.dart';

class IllustrationPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    // =================================================================
    // PAINT OBJECTS - Define how we want to draw (colors, styles, etc.)
    // =================================================================

    // Paint for outlines (strokes)
    final paint = Paint()
      ..style = PaintingStyle.stroke  // Draw only outlines
      ..strokeWidth = 2.5             // Thickness of lines
      ..color = Colors.black87;       // Dark gray color

    // Paint for filled shapes (background)
    final fillPaint = Paint()
      ..style = PaintingStyle.fill    // Fill the shape completely
      ..color = Colors.white;         // White background

    // Paint for accent elements (decorative stars, circles)
    final accentPaint = Paint()
      ..style = PaintingStyle.fill
      ..color = const Color(0xFF4F46E5);  // Indigo color

    // =================================================================
    // DRAW CERTIFICATE/DOCUMENT BACKGROUND
    // =================================================================
    // This creates the rounded rectangle "certificate" behind the figure

    final rect = RRect.fromRectAndRadius(
      Rect.fromLTWH(
        size.width * 0.15,   // Left: 15% from left edge
        size.height * 0.25,  // Top: 25% from top
        size.width * 0.7,    // Width: 70% of total width
        size.height * 0.5,   // Height: 50% of total height
      ),
      const Radius.circular(8),  // Rounded corners with 8px radius
    );

    // Draw the white filled rectangle first, then the black outline
    canvas.drawRRect(rect, fillPaint);
    canvas.drawRRect(rect, paint);

    // =================================================================
    // CALCULATE CENTER POSITION FOR THE STICK FIGURE
    // =================================================================

    final centerX = size.width * 0.5;   // Horizontal center
    final centerY = size.height * 0.5;  // Vertical center

    // =================================================================
    // DRAW STICK FIGURE - HEAD
    // =================================================================
    // Draw a circle for the head with white fill and black outline

    canvas.drawCircle(
      Offset(centerX, centerY - 20),  // Position: center, 20px up
      15,                              // Radius: 15px
      fillPaint,                       // White fill
    );
    canvas.drawCircle(
      Offset(centerX, centerY - 20),
      15,
      paint,  // Black outline
    );

    // =================================================================
    // DRAW STICK FIGURE - BODY
    // =================================================================
    // A vertical line from below the head to the hips

    final bodyPath = Path();
    bodyPath.moveTo(centerX, centerY - 5);   // Start: just below head
    bodyPath.lineTo(centerX, centerY + 35);  // End: at hips level
    canvas.drawPath(bodyPath, paint);

    // =================================================================
    // DRAW STICK FIGURE - ARMS (RAISED IN CELEBRATION!)
    // =================================================================

    // Left arm - goes up and to the left
    final leftArmPath = Path();
    leftArmPath.moveTo(centerX, centerY + 5);      // Start: from shoulders
    leftArmPath.lineTo(centerX - 25, centerY - 15); // End: up and left
    canvas.drawPath(leftArmPath, paint);

    // Right arm - goes up and to the right
    final rightArmPath = Path();
    rightArmPath.moveTo(centerX, centerY + 5);      // Start: from shoulders
    rightArmPath.lineTo(centerX + 25, centerY - 15); // End: up and right
    canvas.drawPath(rightArmPath, paint);

    // =================================================================
    // DRAW STICK FIGURE - LEGS
    // =================================================================

    // Left leg
    final leftLegPath = Path();
    leftLegPath.moveTo(centerX, centerY + 35);      // Start: from hips
    leftLegPath.lineTo(centerX - 15, centerY + 60); // End: down and left
    canvas.drawPath(leftLegPath, paint);

    // Right leg
    final rightLegPath = Path();
    rightLegPath.moveTo(centerX, centerY + 35);     // Start: from hips
    rightLegPath.lineTo(centerX + 15, centerY + 60); // End: down and right
    canvas.drawPath(rightLegPath, paint);

    // =================================================================
    // DRAW DECORATIVE ELEMENTS
    // =================================================================

    // Stars around the figure (celebration effect)
    _drawStar(canvas, Offset(centerX - 40, centerY - 30), 6, accentPaint);
    _drawStar(canvas, Offset(centerX + 35, centerY - 25), 8, accentPaint);

    // Small decorative circles
    canvas.drawCircle(Offset(centerX - 35, centerY + 10), 3, accentPaint);
    canvas.drawCircle(Offset(centerX + 40, centerY + 15), 4, accentPaint);

    // =================================================================
    // DRAW DECORATIVE PLANT/FLOWER (Bottom right corner)
    // =================================================================

    // Plant stem (green line)
    final plantPath = Path();
    plantPath.moveTo(size.width * 0.85, size.height * 0.8);   // Bottom
    plantPath.lineTo(size.width * 0.85, size.height * 0.75);  // Top
    canvas.drawPath(
      plantPath,
      Paint()
        ..color = Colors.green
        ..strokeWidth = 2,
    );

    // Flower on top (pink circle)
    canvas.drawCircle(
      Offset(size.width * 0.85, size.height * 0.72),
      4,
      Paint()..color = const Color(0xFFEC4899),  // Pink color
    );
  }

  // =================================================================
  // HELPER METHOD: Draw a 5-pointed star
  // =================================================================
  void _drawStar(Canvas canvas, Offset center, double radius, Paint paint) {
    final path = Path();

    // Draw 5 points of the star
    for (int i = 0; i < 5; i++) {
      // Calculate angle for each point (star points are every 144 degrees)
      final angle = (i * 4 * pi) / 5;

      // Calculate x and y coordinates using trigonometry
      final x = center.dx + radius * cos(angle);
      final y = center.dy + radius * sin(angle);

      if (i == 0) {
        path.moveTo(x, y);  // Start the path
      } else {
        path.lineTo(x, y);  // Draw line to next point
      }
    }

    path.close();  // Connect last point back to first
    canvas.drawPath(path, paint);
  }

  // =================================================================
  // shouldRepaint: Controls when to redraw
  // =================================================================
  // Return false because our illustration is static (doesn't change)
  // Return true if you have animations or dynamic content

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}


// =================================================================
// HOW TO USE THIS IN YOUR SCREEN:
// =================================================================
/*

CustomPaint(
  painter: IllustrationPainter(),
  size: Size(280, 280),  // The size of the drawing area
)

*/


// =================================================================
// WHY USE CustomPainter INSTEAD OF IMAGES OR WIDGETS?
// =================================================================
/*

1. ✅ SCALABILITY: Vector graphics scale perfectly to any size without pixelation
   - An image would look blurry when scaled up
   - This always looks crisp and sharp

2. ✅ PERFORMANCE: Drawing on canvas is more efficient than stacking many widgets
   - Faster rendering
   - Less memory usage

3. ✅ FILE SIZE: No need to include image assets in your app
   - Reduces app bundle size
   - No need to manage different resolutions (1x, 2x, 3x)

4. ✅ CUSTOMIZATION: Easy to change colors, sizes, or elements programmatically
   - Can add parameters to the painter constructor
   - Can create themes or variations easily

5. ✅ ANIMATION FRIENDLY: Can be easily animated by changing values
   - You could make the stick figure wave
   - Could animate the stars spinning
   - Could add color transitions

6. ✅ CONTROL: Complete control over every pixel
   - Precise positioning
   - Custom shapes not available as widgets
   - Complex graphics that would be difficult with widgets alone

*/


// =================================================================
// ALTERNATIVE WITHOUT CustomPainter (Not Recommended for This Case):
// =================================================================
/*

Stack(
  children: [
    // Certificate background
    Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.black87, width: 2.5),
        borderRadius: BorderRadius.circular(8),
      ),
    ),
    // Head
    Positioned(
      child: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.white,
          border: Border.all(color: Colors.black87, width: 2.5),
        ),
      ),
    ),
    // Body, arms, legs... (would need many Container/Positioned widgets)
    // This becomes complex, hard to maintain, and less performant
  ],
)

❌ Problems with widget approach:
- Too many nested widgets
- Harder to position precisely
- More memory overhead
- Difficult to create custom shapes like the star
- Can't draw lines as easily

*/