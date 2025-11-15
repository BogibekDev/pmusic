import 'dart:math';

import 'package:flutter/material.dart';
import 'package:pmusic/core/extensions/color_extension.dart';

class CircularLineLoader extends StatefulWidget {
  const CircularLineLoader({required this.color, super.key, this.size = 18.0});

  final double size;
  final Color color;

  @override
  State<CircularLineLoader> createState() => _CircularLineLoaderState();
}

class _CircularLineLoaderState extends State<CircularLineLoader>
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
        angle: _controller.value * pi, // 2π radians
        child: child,
      ),
      child: CircularProgressIndicator(
        strokeWidth: 2.5,
        backgroundColor: widget.color.withCustomOpacity(0.4),
        valueColor: AlwaysStoppedAnimation(widget.color),
      ),
    ),
  );
}
