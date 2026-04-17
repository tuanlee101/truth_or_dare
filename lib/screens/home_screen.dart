import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_theme.dart';
import 'game_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _heartController;

  @override
  void initState() {
    super.initState();
    _heartController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _heartController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: Stack(
            children: [
              // Floating hearts background
              ..._buildFloatingHearts(),
              // Main content
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Logo / Title area
                      _buildTitle(),
                      const SizedBox(height: 16),
                      _buildSubtitle(),
                      const SizedBox(height: 60),
                      // Main heart icon
                      _buildHeartIcon(),
                      const SizedBox(height: 60),
                      // Start button
                      _buildStartButton(context),
                      const SizedBox(height: 24),
                      _buildAgeWarning(),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTitle() {
    return Text(
      '💕 Truth or Dare',
      style: GoogleFonts.playfairDisplay(
        fontSize: 38,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        letterSpacing: 1.2,
      ),
      textAlign: TextAlign.center,
    )
        .animate()
        .fadeIn(duration: 800.ms)
        .slideY(begin: -0.3, end: 0, duration: 800.ms, curve: Curves.easeOut);
  }

  Widget _buildSubtitle() {
    return Text(
      'Dành cho các cặp đôi',
      style: GoogleFonts.satisfy(
        fontSize: 22,
        color: AppTheme.softPink,
        letterSpacing: 1.5,
      ),
    )
        .animate(delay: 200.ms)
        .fadeIn(duration: 800.ms)
        .slideY(begin: -0.2, end: 0, duration: 800.ms);
  }

  Widget _buildHeartIcon() {
    return AnimatedBuilder(
      animation: _heartController,
      builder: (context, child) {
        final scale = 1.0 + (_heartController.value * 0.15);
        return Transform.scale(
          scale: scale,
          child: Container(
            width: 120,
            height: 120,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  AppTheme.primaryRed.withOpacity(0.3),
                  Colors.transparent,
                ],
              ),
            ),
            child: const Center(
              child: Text('❤️‍🔥', style: TextStyle(fontSize: 72)),
            ),
          ),
        );
      },
    )
        .animate(delay: 400.ms)
        .fadeIn(duration: 600.ms)
        .scale(begin: const Offset(0.5, 0.5), end: const Offset(1, 1));
  }

  Widget _buildStartButton(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (_, animation, __) => const GameScreen(),
            transitionsBuilder: (_, animation, __, child) {
              return FadeTransition(
                opacity: animation,
                child: ScaleTransition(
                  scale: Tween<double>(begin: 0.9, end: 1.0).animate(
                    CurvedAnimation(parent: animation, curve: Curves.easeOut),
                  ),
                  child: child,
                ),
              );
            },
            transitionDuration: const Duration(milliseconds: 400),
          ),
        );
      },
      child: Container(
        width: double.infinity,
        height: 64,
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [AppTheme.primaryRed, Color(0xFFFF6B6B)],
          ),
          borderRadius: BorderRadius.circular(32),
          boxShadow: [
            BoxShadow(
              color: AppTheme.primaryRed.withOpacity(0.5),
              blurRadius: 20,
              spreadRadius: 2,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Center(
          child: Text(
            '🎮  BẮT ĐẦU CHƠI',
            style: GoogleFonts.nunito(
              fontSize: 20,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    )
        .animate(delay: 600.ms)
        .fadeIn(duration: 600.ms)
        .slideY(begin: 0.3, end: 0, duration: 600.ms, curve: Curves.easeOut);
  }

  Widget _buildAgeWarning() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.08),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white24),
      ),
      child: Text(
        '🔞  Dành cho người trên 18 tuổi',
        style: GoogleFonts.nunito(
          fontSize: 13,
          color: Colors.white60,
          letterSpacing: 0.5,
        ),
      ),
    )
        .animate(delay: 800.ms)
        .fadeIn(duration: 600.ms);
  }

  List<Widget> _buildFloatingHearts() {
    final positions = [
      {'left': 20.0, 'top': 80.0, 'size': 16.0, 'delay': 0},
      {'right': 30.0, 'top': 120.0, 'size': 12.0, 'delay': 300},
      {'left': 60.0, 'bottom': 200.0, 'size': 20.0, 'delay': 500},
      {'right': 50.0, 'bottom': 280.0, 'size': 14.0, 'delay': 200},
      {'left': 40.0, 'top': 300.0, 'size': 10.0, 'delay': 700},
      {'right': 80.0, 'top': 400.0, 'size': 18.0, 'delay': 100},
    ];

    return positions.map((pos) {
      Widget heart = Text(
        '♥',
        style: TextStyle(
          fontSize: pos['size'] as double,
          color: AppTheme.softPink.withOpacity(0.3),
        ),
      )
          .animate(onPlay: (controller) => controller.repeat(reverse: true))
          .fadeIn(
            duration: 2000.ms,
            delay: Duration(milliseconds: (pos['delay'] as int)),
          )
          .then()
          .fadeOut(duration: 2000.ms);

      return Positioned(
        left: pos['left'] as double?,
        right: pos['right'] as double?,
        top: pos['top'] as double?,
        bottom: pos['bottom'] as double?,
        child: heart,
      );
    }).toList();
  }
}
