import 'package:flutter/material.dart';

class RotatingRingLoader extends StatefulWidget {
  const RotatingRingLoader({required this.color, super.key, this.size = 18.0});

  final double size;
  final Color color;

  @override
  State<RotatingRingLoader> createState() => _RotatingRingLoaderState();
}

class _RotatingRingLoaderState extends State<RotatingRingLoader>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(duration: const Duration(seconds: 1), vsync: this)..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => SizedBox(
    width: widget.size,
    height: widget.size,
    child: AnimatedBuilder(
      animation: _controller,
      builder: (_, child) => Transform.rotate(
        angle: _controller.value * 6.28, // 2π radians
        child: child,
      ),
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        valueColor: AlwaysStoppedAnimation(widget.color),
      ),
    ),
  );
}
