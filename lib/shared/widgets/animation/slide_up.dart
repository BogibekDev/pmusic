import 'package:flutter/material.dart';

class SlideUpFadeTransition extends StatefulWidget {
  const SlideUpFadeTransition({
    required this.child,
    super.key,
    this.duration = const Duration(milliseconds: 800),
    this.curve = Curves.easeOut,
    this.delayedDuration,
    this.disableSlide = false,
  });

  final Widget child;
  final Duration duration;
  final Curve curve;
  final Duration? delayedDuration;
  final bool disableSlide;

  @override
  State<SlideUpFadeTransition> createState() => _SlideUpFadeTransitionState();
}

class _SlideUpFadeTransitionState extends State<SlideUpFadeTransition>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(duration: widget.duration, vsync: this);

    final curvedAnimation = CurvedAnimation(parent: _controller, curve: widget.curve);

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1), // Slightly from bottom
      end: Offset.zero,
    ).animate(curvedAnimation);

    _fadeAnimation = Tween<double>(begin: 0, end: 1.0).animate(curvedAnimation);

    if (!widget.disableSlide) {
      Future.delayed(widget.delayedDuration ?? Duration.zero, () {
        _controller.forward();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (widget.disableSlide) return widget.child;

    return SlideTransition(
      position: _slideAnimation,
      child: FadeTransition(opacity: _fadeAnimation, child: widget.child),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
