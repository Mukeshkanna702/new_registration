import 'package:flutter/material.dart';
import 'package:new_registration/features/core/constants/app_icons.dart';

class AnimatedSignUpIcon extends StatefulWidget {
  const AnimatedSignUpIcon({super.key});

  @override
  _AnimatedSignUpIconState createState() => _AnimatedSignUpIconState();
}

class _AnimatedSignUpIconState extends State<AnimatedSignUpIcon>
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
      child: const Icon(AppIcons.signup, size: 64, color: Colors.blueGrey),
    );
  }
}
