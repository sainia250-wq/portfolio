import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

class ScrollReveal extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final Axis direction;
  final double offset;
  final double visibleFractionThreshold;

  const ScrollReveal({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 600),
    this.direction = Axis.vertical,
    this.offset = 40.0,
    this.visibleFractionThreshold = 0.15,
  });

  @override
  State<ScrollReveal> createState() => _ScrollRevealState();
}

class _ScrollRevealState extends State<ScrollReveal> {
  late final Key _visibilityKey;
  bool _isVisible = false;

  @override
  void initState() {
    super.initState();
    // Use a stable unique key generated once in initState to avoid re-creation on builds
    _visibilityKey = Key('scroll_reveal_${identityHashCode(this)}');
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _visibilityKey,
      onVisibilityChanged: (visibilityInfo) {
        if (visibilityInfo.visibleFraction >= widget.visibleFractionThreshold && !_isVisible) {
          if (mounted) {
            setState(() {
              _isVisible = true;
            });
          }
        }
      },
      child: Animate(
        target: _isVisible ? 1.0 : 0.0,
        effects: [
          FadeEffect(
            delay: widget.delay,
            duration: widget.duration,
            curve: Curves.easeOutCubic,
          ),
          SlideEffect(
            delay: widget.delay,
            duration: widget.duration,
            begin: widget.direction == Axis.vertical
                ? Offset(0, widget.offset / 100)
                : Offset(widget.offset / 100, 0),
            end: Offset.zero,
            curve: Curves.easeOutCubic,
          ),
        ],
        child: widget.child,
      ),
    );
  }
}
