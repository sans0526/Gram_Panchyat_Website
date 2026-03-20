import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'routing/router.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const KuchiGrampanchayatApp());
}

class KuchiGrampanchayatApp extends StatelessWidget {
  const KuchiGrampanchayatApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'स्वागतम! कुची ग्रामपंचायत',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0f172a),
          primary: const Color(0xFF2563eb),
          secondary: const Color(0xFFf59e0b),
          surface: Colors.white,
          background: const Color(0xFFf8fafc),
        ),
        textTheme: GoogleFonts.poppinsTextTheme(),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            elevation: 0,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
          ),
        ),
      ),
      routerConfig: AppRouter,
    );
  }
}
