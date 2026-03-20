import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HeroSection extends StatelessWidget {
  const HeroSection({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = width < 800 ? 400 : 500;

    return Stack(
      children: [
        // Background Image with better handling
        Container(
          width: double.infinity,
          height: height + 100, // Extra height for parallax effect feel
          decoration: BoxDecoration(
            image: DecorationImage(
              image: const AssetImage('assets/images/banner.png'),
              fit: BoxFit.cover,
              colorFilter: ColorFilter.mode(
                Colors.black.withOpacity(0.3),
                BlendMode.darken,
              ),
            ),
          ),
        ),
        // Vibrant Gradient Overlay
        Container(
          width: double.infinity,
          height: height + 100,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                const Color(0xFF0f172a).withOpacity(0.2),
                const Color(0xFF0f172a).withOpacity(0.8),
              ],
            ),
          ),
        ),
        // Content
        Positioned.fill(
          child: Center(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              constraints: const BoxConstraints(maxWidth: 1000),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: BoxDecoration(
                      color: const Color(0xFFf59e0b).withOpacity(0.2),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: const Color(0xFFf59e0b).withOpacity(0.5)),
                    ),
                    child: const Text(
                      'एक प्रगत आणि पारदर्शक ग्रामपंचायत',
                      style: TextStyle(color: Color(0xFFfacc15), fontWeight: FontWeight.bold, letterSpacing: 1.2),
                    ),
                  ),
                  const SizedBox(height: 24),
                  ShaderMask(
                    shaderCallback: (bounds) => const LinearGradient(
                      colors: [Colors.white, Color(0xFFcbd5e1)],
                    ).createShader(bounds),
                    child: Text(
                      'स्वागतम! कुची ग्रामपंचायत',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: width < 800 ? 42 : 72,
                        fontWeight: FontWeight.w900,
                        color: Colors.white,
                        height: 1.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'स्वच्छ, सुंदर आणि समृद्ध ग्रामपंचायत निर्मितीसाठी आम्ही कटिबद्ध आहोत. आधुनिक तंत्रज्ञानाचा वापर करून ग्रामस्थांना तत्पर सेवा पुरवणे हे आमचे ध्येय आहे.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: width < 800 ? 18 : 22,
                      color: const Color(0xFFe2e8f0),
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 48),
                  Wrap(
                    spacing: 20,
                    runSpacing: 20,
                    alignment: WrapAlignment.center,
                    children: [
                      ElevatedButton(
                        onPressed: () => context.go('/services'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF2563eb),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                          elevation: 20,
                          shadowColor: const Color(0xFF2563eb).withOpacity(0.5),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text('योजना व सेवा', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                            SizedBox(width: 10),
                            Icon(Icons.arrow_forward),
                          ],
                        ),
                      ),
                      OutlinedButton(
                        onPressed: () => context.go('/contact'),
                        style: OutlinedButton.styleFrom(
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: Colors.white, width: 2),
                          padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 24),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('संपर्क साधा', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
