import 'package:flutter/material.dart';
import 'dart:math' as math;
import 'package:new_registration/features/auth/presentation/login_screen.dart';
import 'package:new_registration/features/auth/presentation/signup_page.dart';
import 'package:new_registration/features/core/widgets/bubble_background.dart';
import 'package:new_registration/features/core/widgets/glassmorphic_button.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with TickerProviderStateMixin {
  late AnimationController _bubbleController;
  late AnimationController _fadeController;
  late Animation<double> _fadeAnimation;
  final List<Bubble> _bubbles = [];

  @override
  void initState() {
    super.initState();

    _bubbleController = AnimationController(
      vsync: this,
      duration: Duration(seconds: 20),
    )..repeat();

    _fadeController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 1200),
    );

    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves.easeInOut,
    );

    _fadeController.forward();

    // Generate bubbles with beautiful color palette
    final bubbleColors = [
      Color(0xFFFF6B9D), // Pink
      Color(0xFFC371F6), // Purple
      Color(0xFF4FACFE), // Blue
      Color(0xFF43E97B), // Green
      Color(0xFFFFA62E), // Orange
      Color(0xFFFA709A), // Rose
      Color(0xFF30CFD0), // Cyan
      Color(0xFFFEE140), // Yellow
    ];

    for (int i = 0; i < 15; i++) {
      _bubbles.add(
        Bubble(
          x: math.Random().nextDouble(),
          y: math.Random().nextDouble(),
          size: math.Random().nextDouble() * 80 + 40,
          speed: math.Random().nextDouble() * 0.5 + 0.3,
          color: bubbleColors[math.Random().nextInt(bubbleColors.length)]
              .withOpacity(0.4),
        ),
      );
    }
  }

  @override
  void dispose() {
    _bubbleController.dispose();
    _fadeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Gradient Background
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Color(0xFF667eea),
                  Color(0xFF764ba2),
                  Color(0xFFf093fb),
                ],
              ),
            ),
          ),

          // Animated Bubbles
          AnimatedBuilder(
            animation: _bubbleController,
            builder: (context, child) {
              return CustomPaint(
                painter: BubblePainter(_bubbles, _bubbleController.value),
                size: Size.infinite,
              );
            },
          ),

          // Glassmorphic overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.white.withOpacity(0.1),
                  Colors.white.withOpacity(0.05),
                ],
              ),
            ),
          ),

          // Content
          SafeArea(
            child: FadeTransition(
              opacity: _fadeAnimation,
              child: Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo with glow effect
                      Container(
                        padding: EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: Colors.white.withOpacity(0.2),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.white.withOpacity(0.3),
                              blurRadius: 30,
                              spreadRadius: 5,
                            ),
                          ],
                        ),
                        child: Icon(
                          Icons.security_rounded,
                          size: 80,
                          color: Colors.white,
                        ),
                      ),

                      SizedBox(height: 48),

                      // Title with shimmer effect
                      ShaderMask(
                        shaderCallback: (bounds) => LinearGradient(
                          colors: [
                            Colors.white,
                            Colors.white.withOpacity(0.8),
                            Colors.white,
                          ],
                          stops: [0.0, 0.5, 1.0],
                        ).createShader(bounds),
                        child: Text(
                          'Welcome',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 48,
                            color: Colors.white,
                            letterSpacing: 1.5,
                          ),
                        ),
                      ),

                      SizedBox(height: 16),

                      Text(
                        'Begin your journey with us',
                        style: TextStyle(
                          fontSize: 18,
                          color: Colors.white.withOpacity(0.9),
                          fontWeight: FontWeight.w300,
                          letterSpacing: 0.5,
                        ),
                        textAlign: TextAlign.center,
                      ),

                      SizedBox(height: 60),

                      // Glassmorphic Create Account Button
                      GlassmorphicButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => SignupPage()),
                        ),
                        isPrimary: true,
                        child: Text(
                          'Create Account',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      SizedBox(height: 20),

                      // Glassmorphic Login Button
                      GlassmorphicButton(
                        onPressed: () => Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => LoginPage()),
                        ),
                        isPrimary: false,
                        child: Text(
                          'Log In',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),

                      SizedBox(height: 40),

                      // Footer text
                      Text(
                        'Secure • Fast • Reliable',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.white.withOpacity(0.7),
                          fontWeight: FontWeight.w300,
                          letterSpacing: 2,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
