import 'package:flutter/material.dart';
import '../core/constants/app_icons.dart';

class AnimatedLoginIcon extends StatefulWidget {
  const AnimatedLoginIcon({super.key});

  @override
  _AnimatedLoginIconState createState() => _AnimatedLoginIconState();
}

class _AnimatedLoginIconState extends State<AnimatedLoginIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: Tween(begin: -0.02, end: 0.02).animate(_controller),
      child: const Icon(AppIcons.login, size: 64, color: Colors.blueGrey),
    );
  }
}
