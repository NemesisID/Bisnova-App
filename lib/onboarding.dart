import 'package:flutter/material.dart';

class OnboardingPage extends StatelessWidget {
  const OnboardingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    // Palette Colors
    const Color mainBlue = Color(0xFF3B82F6); 
    const Color waveLightBlue = Color(0xFFBFDBFE); // Lighter
    const Color textSubtitleBlue = Color(0xFF60A5FA);

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // -----------------------------------------------------------
          // LAYER 1: Top Light Blue Wave (Back)
          // -----------------------------------------------------------
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.6,
            child: CustomPaint(
              painter: TopLightWavePainter(color: waveLightBlue),
            ),
          ),

          // -----------------------------------------------------------
          // LAYER 2: Top Dark Blue Wave (Front)
          // -----------------------------------------------------------
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: size.height * 0.5,
            child: CustomPaint(
              painter: TopDarkWavePainter(color: mainBlue),
            ),
          ),

          // -----------------------------------------------------------
          // LAYER 3: Bottom Blue Wave (Footer)
          // -----------------------------------------------------------
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            height: size.height * 0.35,
            child: CustomPaint(
              painter: BottomWavePainter(color: mainBlue),
            ),
          ),

          // -----------------------------------------------------------
          // LAYER 4: Content
          // -----------------------------------------------------------
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: size.height * 0.38),

                  // LOGO & TEXT
                  // Using the asset logo image
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // The Logo Icon
                      SizedBox(
                        width: 50,
                        height: 50,
                        child: Image.asset(
                          'assets/image/Logo.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                      const SizedBox(width: 8),
                      // "isNova" text
                      const Text(
                        'isNova',
                        style: TextStyle(
                          fontSize: 40,
                          fontWeight: FontWeight.w700,
                          color: mainBlue,
                          letterSpacing: -0.5,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  // TAGLINE
                  const Text(
                    'Digitalisasi\nUMKM Tanpa\nRibet',
                    style: TextStyle(
                      fontSize: 32,
                      height: 1.2,
                      fontWeight: FontWeight.w400,
                      color: textSubtitleBlue, 
                    ),
                  ),
                  
                  const Spacer(),
                ],
              ),
            ),
          ),
          
          // BUTTON FLOATING IN WAVE
          Positioned(
             bottom: 40,
             right: 24, // Align with padding
             child: OutlinedButton(
                onPressed: () {},
                style: OutlinedButton.styleFrom(
                  side: const BorderSide(color: Colors.white, width: 2),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 12),
                  foregroundColor: Colors.white, // Ripple color
                ),
                child: const Text(
                  'Mulai',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                  ),
                ),
             ),
           ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------
// PAINTERS (Unchanged shapes as they were good)
// ------------------------------------------------------

class TopLightWavePainter extends CustomPainter {
  final Color color;
  TopLightWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(0, size.height * 0.7);
    path.cubicTo(
      size.width * 0.25, size.height * 0.85,
      size.width * 0.6, size.height * 0.6,
      size.width, size.height * 0.4
    );
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class TopDarkWavePainter extends CustomPainter {
  final Color color;
  TopDarkWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Path path = Path();
    path.moveTo(0, 0);
    path.lineTo(0, size.height * 0.55);
    path.cubicTo(
      size.width * 0.2, size.height * 0.85,
      size.width * 0.5, size.height * 0.6,
      size.width, size.height * 0.25
    );
    path.lineTo(size.width, 0);
    path.close();

    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class BottomWavePainter extends CustomPainter {
  final Color color;
  BottomWavePainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final Paint paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final Path path = Path();
    path.moveTo(0, size.height);
    path.lineTo(0, size.height * 0.85); 
    path.cubicTo(
      size.width * 0.3, size.height * 0.9, 
      size.width * 0.5, size.height * 0.6, 
      size.width, size.height * 0.45 
    );
    path.lineTo(size.width, size.height);
    path.close();

    canvas.drawPath(path, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
