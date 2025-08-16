import 'package:flutter/material.dart';
import 'dart:math';

class OnboardingScreen2 extends StatefulWidget {
  const OnboardingScreen2({super.key});

  @override
  _OnboardingScreen2State createState() => _OnboardingScreen2State();
}

class _OnboardingScreen2State extends State<OnboardingScreen2>
    with TickerProviderStateMixin {
  late AnimationController _rotationController;
  late AnimationController _floatController;

  @override
  void initState() {
    super.initState();
    _rotationController = AnimationController(
      duration: Duration(seconds: 3),
      vsync: this,
    )..repeat();

    _floatController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _rotationController.dispose();
    _floatController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: 80),

          // Animated icon at top
          AnimatedBuilder(
            animation: _floatController,
            builder: (context, child) {
              return Transform.translate(
                offset: Offset(0, sin(_floatController.value * 2 * pi) * 5),
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Color(0xFF6366F1).withOpacity(0.3),
                        blurRadius: 20,
                        spreadRadius: 2,
                      ),
                    ],
                  ),
                  child: Icon(Icons.flash_on, color: Colors.white, size: 40),
                ),
              );
            },
          ),

          SizedBox(height: 80),

          // Main illustration with floating elements
          Container(
            width: 300,
            height: 200,
            padding: EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Color(0xFF1F2937),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 2,
                ),
              ],
            ),
            child: Stack(
              children: [
                // Central lightning bolt with rotation
                Center(
                  child: AnimatedBuilder(
                    animation: _rotationController,
                    builder: (context, child) {
                      return Transform.rotate(
                        angle: _rotationController.value * 2 * pi * 0.1,
                        child: Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(40),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF3B82F6).withOpacity(0.5),
                                blurRadius: 15,
                                spreadRadius: 3,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.flash_on,
                            color: Color(0xFF3B82F6),
                            size: 40,
                          ),
                        ),
                      );
                    },
                  ),
                ),
                // Floating animated circles
                ...List.generate(4, (index) {
                  final positions = [
                    Offset(30, 30),
                    Offset(220, 20),
                    Offset(40, 140),
                    Offset(200, 150),
                  ];
                  final colors = [
                    Color(0xFF3B82F6),
                    Color(0xFF8B5CF6),
                    Color(0xFF06B6D4),
                    Color(0xFF8B5CF6),
                  ];
                  final sizes = [20.0, 15.0, 18.0, 22.0];

                  return AnimatedBuilder(
                    animation: _floatController,
                    builder: (context, child) {
                      return Positioned(
                        left:
                            positions[index].dx +
                            sin(_floatController.value * 2 * pi + index) * 10,
                        top:
                            positions[index].dy +
                            cos(_floatController.value * 2 * pi + index) * 8,
                        child: Container(
                          width: sizes[index],
                          height: sizes[index],
                          decoration: BoxDecoration(
                            color: colors[index].withOpacity(0.6),
                            borderRadius: BorderRadius.circular(
                              sizes[index] / 2,
                            ),
                            boxShadow: [
                              BoxShadow(
                                color: colors[index].withOpacity(0.3),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ],
            ),
          ),

          SizedBox(height: 80),

          // Title with gradient text
          ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
            ).createShader(bounds),
            child: Text(
              'Powered by P2P technology',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: 20),

          // Description
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              'Lightning-fast streaming with smart peer-to-peer connections',
              style: TextStyle(color: Colors.grey[400], fontSize: 16),
              textAlign: TextAlign.center,
            ),
          ),

          SizedBox(height: 40),
        ],
      ),
    );
  }
}