import 'dart:math';

import 'package:flutter/material.dart';

class RotatingCard extends StatefulWidget {
  final Widget child;

  const RotatingCard({super.key, required this.child});

  @override
  State<RotatingCard> createState() => _RotatingCardState();
}

class _RotatingCardState extends State<RotatingCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _rotationAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      vsync: this,
    );
    _rotationAnimation = Tween<double>(begin: 0, end: 360).animate(_controller);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        _controller.forward(from: 0.0); // Trigger animation on tap
      },
      child: AnimatedBuilder(
        animation: _rotationAnimation,
        builder: (context, child) => Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..rotateY(_rotationAnimation.value * pi / 180),
          child: child,
        ),
        child: widget.child,
      ),
    );
  }
}
