import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';
import 'dart:async';
import 'main_navigation.dart'; // Import your navigation wrapper

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  late AnimationController _entranceController;
  late Animation<double> _logoFade;
  late Animation<double> _logoScale;
  late Animation<double> _textFade;
  late Animation<Offset> _textSlide;

  @override
  void initState() {
    super.initState();

    _entranceController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2800),
    );

    _logoFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entranceController, curve: const Interval(0.0, 0.4, curve: Curves.easeIn)),
    );

    _logoScale = Tween<double>(begin: 0.85, end: 1.0).animate(
      CurvedAnimation(parent: _entranceController, curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack)),
    );

    _textFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _entranceController, curve: const Interval(0.5, 0.8, curve: Curves.easeIn)),
    );

    _textSlide = Tween<Offset>(begin: const Offset(0, 0.15), end: Offset.zero).animate(
      CurvedAnimation(parent: _entranceController, curve: const Interval(0.5, 0.9, curve: Curves.easeOutQuart)),
    );

    _entranceController.forward();

    // 4 SECOND NAVIGATION LOGIC
    Timer(const Duration(seconds: 4), () {
      if (mounted) {
        Navigator.pushReplacement(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) => const MainNavigationWrapper(),
            transitionsBuilder: (context, animation, secondaryAnimation, child) {
              return FadeTransition(opacity: animation, child: child);
            },
            transitionDuration: const Duration(milliseconds: 1000),
          ),
        );
      }
    });
  }

  @override
  void dispose() {
    _entranceController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: 100.w,
        height: 100.h,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF1A1D23), Color(0xFF0F1115), Color(0xFF050505)],
          ),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Positioned(
              top: -5.h,
              right: -5.w,
              child: _buildAmbientLight(const Color(0xFF00D1FF).withOpacity(0.05), 70.w),
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FadeTransition(
                  opacity: _logoFade,
                  child: ScaleTransition(
                    scale: _logoScale,
                    child: _buildProfessionalLogo(),
                  ),
                ),
                SizedBox(height: 7.h),
                FadeTransition(
                  opacity: _textFade,
                  child: SlideTransition(
                    position: _textSlide,
                    child: Column(
                      children: [
                        _buildBrandName(),
                        SizedBox(height: 1.2.h),
                        _buildTagline(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            _buildSystemFooter(),
          ],
        ),
      ),
    );
  }

  Widget _buildProfessionalLogo() {
    return Container(
      height: 15.h,
      width: 15.h,
      decoration: BoxDecoration(
        color: const Color(0xFF1E2228).withOpacity(0.4),
        borderRadius: BorderRadius.circular(32),
        border: Border.all(color: Colors.white.withOpacity(0.12), width: 1.5),
        boxShadow: [
          BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 20, offset: const Offset(0, 10)),
          BoxShadow(color: const Color(0xFF00D1FF).withOpacity(0.08), blurRadius: 40, spreadRadius: 2),
        ],
      ),
      child: Center(
        child: Icon(Icons.psychology_outlined, color: Colors.white.withOpacity(0.9), size: 9.h),
      ),
    );
  }

  Widget _buildBrandName() {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: 'DEEPFLOW ',
            style: GoogleFonts.plusJakartaSans(fontSize: 26.sp, fontWeight: FontWeight.w800, color: Colors.white),
          ),
          TextSpan(
            text: 'AI',
            style: GoogleFonts.plusJakartaSans(fontSize: 26.sp, fontWeight: FontWeight.w800, color: const Color(0xFF00D1FF)),
          ),
        ],
      ),
    );
  }

  Widget _buildTagline() {
    return Text(
      'NEURAL BEHAVIORAL INTELLIGENCE',
      style: GoogleFonts.inter(fontSize: 14.5.sp, fontWeight: FontWeight.w500, color: Colors.white.withOpacity(0.4), letterSpacing: 1),
    );
  }

  Widget _buildSystemFooter() {
    return Positioned(
      bottom: 8.h,
      child: FadeTransition(
        opacity: _textFade,
        child: Column(
          children: [
            SizedBox(
              width: 35.w,
              child: const LinearProgressIndicator(
                backgroundColor: Colors.white10,
                valueColor: AlwaysStoppedAnimation<Color>(Color(0xFF00D1FF)),
              ),
            ),
            SizedBox(height: 2.5.h),
            Text(
              'INITIALIZING_NEURAL_CORE_V4',
              style: GoogleFonts.jetBrainsMono(fontSize: 12.sp, color: Colors.white.withOpacity(0.25)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAmbientLight(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [color, Colors.transparent])),
    );
  }
}