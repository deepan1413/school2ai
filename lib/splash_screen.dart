import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:school2ai/login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void changeScreen() {
    Future.delayed(const Duration(seconds: 2), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
    });
  }

  @override
  void initState() {
    super.initState();
    changeScreen();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/gini.png', scale: 2),

            const SizedBox(height: 16),

            Animate(
              effects: [
                FadeEffect(duration: 400.ms, curve: Curves.easeOut),
                SlideEffect(
                  begin: const Offset(0.3, 0),
                  end: Offset.zero,
                  duration: 500.ms,
                  curve: Curves.easeOutCubic,
                ),
                ScaleEffect(
                  begin: const Offset(1.2, 1.2),
                  end: const Offset(1.0, 1.0),
                  duration: 500.ms,
                  curve: Curves.easeOutBack,
                ),
              ],
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: "Schools",
                      style: GoogleFonts.aBeeZee(
                        textStyle: Theme.of(context).textTheme.displayLarge,
                      ),
                    ),
                    WidgetSpan(
                      alignment: PlaceholderAlignment.baseline,
                      baseline: TextBaseline.alphabetic,
                      child: ShaderMask(
                        shaderCallback: (bounds) {
                          return const LinearGradient(
                            colors: [
                              Color(0xFE7952F1),
                              Color(0xFFCC50BD),
                            ],
                          ).createShader(bounds);
                        },
                        child: Text(
                          "2AI",
                          style: GoogleFonts.aBeeZee(
                            textStyle:
                                Theme.of(context).textTheme.displayLarge,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 24),

            ShaderMask(
              shaderCallback: (bounds) {
                return const LinearGradient(
                  colors: [
                    Color(0xFE7952F1),
                    Color(0xFFCC50BD),
                  ],
                ).createShader(bounds);
              },
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: const CircularProgressIndicator(
                  strokeWidth: 4,
                  valueColor:
                      AlwaysStoppedAnimation<Color>(Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
