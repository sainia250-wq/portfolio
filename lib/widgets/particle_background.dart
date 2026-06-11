import 'dart:math';
import 'package:flutter/material.dart';

class ParticleBackground extends StatefulWidget {
  final Widget? child;
  const ParticleBackground({super.key, this.child});

  @override
  State<ParticleBackground> createState() => _ParticleBackgroundState();
}

class _ParticleBackgroundState extends State<ParticleBackground>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  final List<Particle> _particles = [];
  final Random _random = Random();
  Size _screenSize = Size.zero;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..addListener(() {
        _updateParticles();
      })..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _initializeParticles(Size size) {
    _screenSize = size;
    _particles.clear();
    
    // Fewer particles on mobile for performance
    final isMobile = size.width < 768;
    final particleCount = isMobile ? 35 : 85;

    for (int i = 0; i < particleCount; i++) {
      _particles.add(
        Particle(
          position: Offset(
            _random.nextDouble() * size.width,
            _random.nextDouble() * size.height,
          ),
          velocity: Offset(
            (_random.nextDouble() - 0.5) * 0.4,
            (_random.nextDouble() - 0.5) * 0.4,
          ),
          size: _random.nextDouble() * 3 + 1,
          baseOpacity: _random.nextDouble() * 0.3 + 0.1,
        ),
      );
    }
  }

  void _updateParticles() {
    if (_screenSize == Size.zero) return;
    setState(() {
      for (var particle in _particles) {
        particle.position += particle.velocity;

        // Wrap around boundaries
        if (particle.position.dx < 0) {
          particle.position = Offset(_screenSize.width, particle.position.dy);
        } else if (particle.position.dx > _screenSize.width) {
          particle.position = Offset(0, particle.position.dy);
        }

        if (particle.position.dy < 0) {
          particle.position = Offset(particle.position.dx, _screenSize.height);
        } else if (particle.position.dy > _screenSize.height) {
          particle.position = Offset(particle.position.dx, 0);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final currentSize = Size(constraints.maxWidth, constraints.maxHeight);
        if (_screenSize != currentSize) {
          _initializeParticles(currentSize);
        }

        final isDark = Theme.of(context).brightness == Brightness.dark;
        
        // Colors for dots & connecting lines based on theme
        final particleColor = isDark 
            ? const Color(0xff6366f1) 
            : const Color(0xff8b5cf6);

        return Stack(
          children: [
            CustomPaint(
              size: Size.infinite,
              painter: ParticlePainter(
                particles: _particles,
                color: particleColor,
                isDark: isDark,
              ),
            ),
            if (widget.child != null) widget.child!,
          ],
        );
      },
    );
  }
}

class Particle {
  Offset position;
  Offset velocity;
  double size;
  double baseOpacity;

  Particle({
    required this.position,
    required this.velocity,
    required this.size,
    required this.baseOpacity,
  });
}

class ParticlePainter extends CustomPainter {
  final List<Particle> particles;
  final Color color;
  final bool isDark;

  ParticlePainter({
    required this.particles,
    required this.color,
    required this.isDark,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..style = PaintingStyle.fill;

    // Draw lines between close particles
    final linePaint = Paint()
      ..strokeWidth = 0.5
      ..style = PaintingStyle.stroke;

    final maxDistance = isDark ? 110.0 : 80.0;

    for (int i = 0; i < particles.length; i++) {
      final p1 = particles[i];
      paint.color = color.withValues(alpha: p1.baseOpacity);
      canvas.drawCircle(p1.position, p1.size, paint);

      for (int j = i + 1; j < particles.length; j++) {
        final p2 = particles[j];
        final distance = (p1.position - p2.position).distance;

        if (distance < maxDistance) {
          // Fade line based on distance
          final opacity = (1.0 - (distance / maxDistance)) * 0.12;
          linePaint.color = color.withValues(alpha: opacity);
          canvas.drawLine(p1.position, p2.position, linePaint);
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant ParticlePainter oldDelegate) => true;
}
