import 'package:flutter/material.dart';

class OnboardingScreen1 extends StatefulWidget {
  const OnboardingScreen1({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _OnboardingScreen1State createState() => _OnboardingScreen1State();
}

class _OnboardingScreen1State extends State<OnboardingScreen1>
    with TickerProviderStateMixin {
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: Duration(seconds: 2),
      vsync: this,
    )..repeat(reverse: true);

    _pulseAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(parent: _pulseController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _pulseController.dispose();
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
            animation: _pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _pulseAnimation.value,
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
                  child: Icon(
                    Icons.people_outline,
                    color: Colors.white,
                    size: 40,
                  ),
                ),
              );
            },
          ),

          SizedBox(height: 80),

          // Main illustration with enhanced styling
          Container(
            width: 300,
            height: 200,
            padding: EdgeInsets.all(40),
            decoration: BoxDecoration(
              color: Color(0xFF2D2D3A),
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
                // Animated network nodes
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Positioned(
                      top: 20,
                      left: 20,
                      child: Transform.scale(
                        scale: 0.9 + (_pulseAnimation.value - 0.8) * 0.5,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xFF3B82F6),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF3B82F6).withOpacity(0.4),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.laptop,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                AnimatedBuilder(
                  animation: _pulseController,
                  builder: (context, child) {
                    return Positioned(
                      top: 20,
                      right: 20,
                      child: Transform.scale(
                        scale: 1.1 - (_pulseAnimation.value - 0.8) * 0.5,
                        child: Container(
                          width: 40,
                          height: 40,
                          decoration: BoxDecoration(
                            color: Color(0xFF8B5CF6),
                            borderRadius: BorderRadius.circular(8),
                            boxShadow: [
                              BoxShadow(
                                color: Color(0xFF8B5CF6).withOpacity(0.4),
                                blurRadius: 8,
                                spreadRadius: 1,
                              ),
                            ],
                          ),
                          child: Icon(
                            Icons.tablet,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                      ),
                    );
                  },
                ),
                Positioned(
                  bottom: 40,
                  left: 50,
                  right: 50,
                  child: Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: Color(0xFF06B6D4),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF06B6D4).withOpacity(0.4),
                          blurRadius: 12,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Icon(Icons.person, color: Colors.white, size: 30),
                  ),
                ),
                // Animated connection lines
                Positioned.fill(
                  child: CustomPaint(
                    painter: AnimatedNetworkLinesPainter(_pulseAnimation.value),
                  ),
                ),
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
              'Stream anywhere on campus',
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
              'Watch your favorite content with friends across the campus network',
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

// Animated Network Lines Painter
class AnimatedNetworkLinesPainter extends CustomPainter {
  final double animationValue;

  AnimatedNetworkLinesPainter(this.animationValue);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.withOpacity(0.3 + animationValue * 0.2)
      ..strokeWidth = 2 + animationValue * 2
      ..style = PaintingStyle.stroke;

    // Draw animated connection lines between nodes
    canvas.drawLine(
      Offset(40, 40),
      Offset(size.width / 2, size.height - 70),
      paint,
    );
    canvas.drawLine(
      Offset(size.width - 40, 40),
      Offset(size.width / 2, size.height - 70),
      paint,
    );
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => true;
}
