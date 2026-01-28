import 'dart:math' as math;
import 'package:flutter/material.dart';

class AnimatedOrb extends StatefulWidget {
  final double size;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final double hoverIntensity;
  final bool rotateOnHover;
  final Duration animationDuration;

  const AnimatedOrb({
    super.key,
    this.size = 300,
    this.primaryColor = const Color(0xFF9C42FF),
    this.secondaryColor = const Color(0xFF4CC2E9),
    this.backgroundColor = Colors.black,
    this.hoverIntensity = 1.5,
    this.rotateOnHover = true,
    this.animationDuration = const Duration(seconds: 8),
  });

  @override
  State<AnimatedOrb> createState() => _AnimatedOrbState();
}

class _AnimatedOrbState extends State<AnimatedOrb>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _pulseController;
  late AnimationController _hoverController;
  
  bool _isHovered = false;

  @override
  void initState() {
    super.initState();
    
    // Reduce animation frequency for better performance
    _rotationController = AnimationController(
      duration: Duration(seconds: widget.animationDuration.inSeconds * 2), // Slower rotation
      vsync: this,
    )..repeat();
    
    _pulseController = AnimationController(
      duration: const Duration(seconds: 4), // Slower pulse
      vsync: this,
    )..repeat(reverse: true);
    
    _hoverController = AnimationController(
      duration: const Duration(milliseconds: 300),
      vsync: this,
    );
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _pulseController.dispose();
    _hoverController.dispose();
    super.dispose();
  }

  void _onHover(bool isHovered) {
    setState(() {
      _isHovered = isHovered;
    });
    
    if (isHovered) {
      _hoverController.forward();
    } else {
      _hoverController.reverse();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _onHover(true),
      onExit: (_) => _onHover(false),
      child: AnimatedBuilder(
        animation: Listenable.merge([
          _rotationController,
          _pulseController,
          _hoverController,
        ]),
        builder: (context, child) {
          return Container(
            width: widget.size,
            height: widget.size,
            child: CustomPaint(
              painter: OrbPainter(
                rotation: _rotationController.value * 2 * math.pi,
                pulse: _pulseController.value,
                hover: _hoverController.value,
                primaryColor: widget.primaryColor,
                secondaryColor: widget.secondaryColor,
                backgroundColor: widget.backgroundColor,
                hoverIntensity: widget.hoverIntensity,
                rotateOnHover: widget.rotateOnHover,
              ),
            ),
          );
        },
      ),
    );
  }
}

class OrbPainter extends CustomPainter {
  final double rotation;
  final double pulse;
  final double hover;
  final Color primaryColor;
  final Color secondaryColor;
  final Color backgroundColor;
  final double hoverIntensity;
  final bool rotateOnHover;

  OrbPainter({
    required this.rotation,
    required this.pulse,
    required this.hover,
    required this.primaryColor,
    required this.secondaryColor,
    required this.backgroundColor,
    required this.hoverIntensity,
    required this.rotateOnHover,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = math.min(size.width, size.height) / 2;
    
    // Create gradient colors with animation
    final animatedPrimary = Color.lerp(
      primaryColor,
      primaryColor.withOpacity(0.8),
      pulse,
    )!;
    
    final animatedSecondary = Color.lerp(
      secondaryColor,
      secondaryColor.withOpacity(0.6),
      pulse,
    )!;

    // Base orb with radial gradient
    final baseGradient = RadialGradient(
      colors: [
        animatedPrimary.withOpacity(0.9),
        animatedSecondary.withOpacity(0.7),
        backgroundColor.withOpacity(0.1),
      ],
      stops: const [0.0, 0.6, 1.0],
    );

    final basePaint = Paint()
      ..shader = baseGradient.createShader(
        Rect.fromCircle(center: center, radius: radius),
      );

    // Draw base orb
    canvas.drawCircle(center, radius * 0.8, basePaint);

    // Animated inner glow
    final glowRadius = radius * (0.6 + pulse * 0.2 + hover * 0.1);
    final glowGradient = RadialGradient(
      colors: [
        animatedPrimary.withOpacity(0.8 + hover * 0.2),
        animatedSecondary.withOpacity(0.4 + hover * 0.3),
        Colors.transparent,
      ],
      stops: const [0.0, 0.5, 1.0],
    );

    final glowPaint = Paint()
      ..shader = glowGradient.createShader(
        Rect.fromCircle(center: center, radius: glowRadius),
      );

    canvas.drawCircle(center, glowRadius, glowPaint);

    // Rotating energy rings
    canvas.save();
    canvas.translate(center.dx, center.dy);
    
    if (rotateOnHover && hover > 0) {
      canvas.rotate(rotation * (1 + hover));
    } else {
      canvas.rotate(rotation);
    }

    _drawEnergyRings(canvas, radius, hover);
    
    canvas.restore();

    // Outer glow effect
    final outerGlowRadius = radius * (1.2 + pulse * 0.3 + hover * hoverIntensity * 0.2);
    final outerGlowGradient = RadialGradient(
      colors: [
        Colors.transparent,
        animatedPrimary.withOpacity(0.1 + hover * 0.1),
        animatedSecondary.withOpacity(0.05 + hover * 0.05),
        Colors.transparent,
      ],
      stops: const [0.0, 0.7, 0.9, 1.0],
    );

    final outerGlowPaint = Paint()
      ..shader = outerGlowGradient.createShader(
        Rect.fromCircle(center: center, radius: outerGlowRadius),
      );

    canvas.drawCircle(center, outerGlowRadius, outerGlowPaint);

    // Hover distortion effect
    if (hover > 0) {
      _drawHoverDistortion(canvas, center, radius, hover);
    }
  }

  void _drawEnergyRings(Canvas canvas, double radius, double hover) {
    final ringPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2.0 + hover * 2.0;

    // Reduce number of rings for better performance
    for (int i = 0; i < 2; i++) { // Reduced from 3 to 2
      final ringRadius = radius * (0.4 + i * 0.2);
      final opacity = 0.3 + hover * 0.4 - i * 0.1;
      
      ringPaint.color = Color.lerp(
        primaryColor,
        secondaryColor,
        i / 1.0, // Adjusted for 2 rings
      )!.withOpacity(opacity);

      canvas.save();
      canvas.rotate((rotation + i * math.pi / 2) * (1 + i * 0.5)); // Adjusted rotation
      
      // Draw partial ring arcs
      canvas.drawArc(
        Rect.fromCircle(center: Offset.zero, radius: ringRadius),
        0,
        math.pi * 1.5,
        false,
        ringPaint,
      );
      
      canvas.restore();
    }
  }

  void _drawHoverDistortion(Canvas canvas, Offset center, double radius, double hover) {
    final distortionPaint = Paint()
      ..color = primaryColor.withOpacity(hover * 0.2)
      ..style = PaintingStyle.fill;

    // Simplified distortion effect for better performance
    const segments = 12; // Reduced from 20 to 12
    
    final path = Path();
    for (int i = 0; i <= segments; i++) {
      final angle = (i / segments) * 2 * math.pi;
      final distortion = math.sin(angle * 2 + rotation) * hover * 8; // Simplified calculation
      final x = center.dx + (radius * 0.9 + distortion) * math.cos(angle);
      final y = center.dy + (radius * 0.9 + distortion) * math.sin(angle);
      
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    
    path.close();
    canvas.drawPath(path, distortionPaint);
  }

  @override
  bool shouldRepaint(covariant OrbPainter oldDelegate) {
    return oldDelegate.rotation != rotation ||
           oldDelegate.pulse != pulse ||
           oldDelegate.hover != hover;
  }
}