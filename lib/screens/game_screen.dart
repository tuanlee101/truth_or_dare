import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:google_fonts/google_fonts.dart';
import 'dart:math';
import '../models/card_model.dart';
import '../data/questions_data.dart';
import '../utils/app_theme.dart';
import 'penalty_screen.dart';

class GameScreen extends StatefulWidget {
  const GameScreen({super.key});

  @override
  State<GameScreen> createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen>
    with SingleTickerProviderStateMixin {
  GameCard? _currentCard;
  bool _isFlipped = false;
  bool _isAnimating = false;
  int _round = 1;
  int _truthCount = 0;
  int _dareCount = 0;
  late AnimationController _flipController;
  late Animation<double> _flipAnimation;

  @override
  void initState() {
    super.initState();
    _flipController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 500),
    );
    _flipAnimation = Tween<double>(begin: 0, end: 1).animate(
      CurvedAnimation(parent: _flipController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _flipController.dispose();
    super.dispose();
  }

  void _pickTruth() {
    if (_isAnimating) return;
    _revealCard(QuestionsData.getRandomTruth());
    _truthCount++;
  }

  void _pickDare() {
    if (_isAnimating) return;
    _revealCard(QuestionsData.getRandomDare());
    _dareCount++;
  }

  void _revealCard(GameCard card) async {
    setState(() {
      _isAnimating = true;
      _isFlipped = false;
      _currentCard = null;
    });
    _flipController.reset();

    await Future.delayed(const Duration(milliseconds: 100));

    setState(() {
      _currentCard = card;
    });

    await _flipController.forward();

    setState(() {
      _isFlipped = true;
      _isAnimating = false;
    });
  }

  void _nextRound() {
    setState(() {
      _currentCard = null;
      _isFlipped = false;
      _round++;
    });
    _flipController.reset();
  }

  void _showPenalty() {
    final penalty = QuestionsData.getRandomPenalty();
    Navigator.push(
      context,
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => PenaltyScreen(card: penalty),
        transitionsBuilder: (_, animation, __, child) {
          return SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 1),
              end: Offset.zero,
            ).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOut),
            ),
            child: child,
          );
        },
        transitionDuration: const Duration(milliseconds: 350),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(gradient: AppTheme.backgroundGradient),
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(context),
              Expanded(
                child: _currentCard == null
                    ? _buildSelectionView()
                    : _buildCardView(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.pop(context),
            child: Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: const Icon(Icons.arrow_back_ios_new,
                  color: Colors.white, size: 18),
            ),
          ),
          const Spacer(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                'Vòng $_round',
                style: GoogleFonts.nunito(
                  fontSize: 18,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                ),
              ),
              Text(
                '💙 $_truthCount  ❤️ $_dareCount',
                style: GoogleFonts.nunito(
                  fontSize: 13,
                  color: Colors.white60,
                ),
              ),
            ],
          ),
          const Spacer(),
          const SizedBox(width: 40),
        ],
      ),
    );
  }

  Widget _buildSelectionView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Chọn thử thách của bạn',
            style: GoogleFonts.playfairDisplay(
              fontSize: 26,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
            textAlign: TextAlign.center,
          ).animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 12),
          Text(
            'Sự thật hay thử thách?',
            style: GoogleFonts.satisfy(
              fontSize: 18,
              color: AppTheme.softPink,
            ),
          ).animate(delay: 100.ms).fadeIn(duration: 500.ms),
          const SizedBox(height: 60),
          Row(
            children: [
              Expanded(
                child: _buildChoiceCard(
                  label: 'SỰ THẬT',
                  emoji: '💬',
                  subtitle: 'Hãy thành thật...',
                  gradient: AppTheme.truthGradient,
                  onTap: _pickTruth,
                  delay: 200,
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: _buildChoiceCard(
                  label: 'THỬ THÁCH',
                  emoji: '🔥',
                  subtitle: 'Dám không?',
                  gradient: AppTheme.dareGradient,
                  onTap: _pickDare,
                  delay: 300,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          _buildRandomButton(),
        ],
      ),
    );
  }

  Widget _buildChoiceCard({
    required String label,
    required String emoji,
    required String subtitle,
    required LinearGradient gradient,
    required VoidCallback onTap,
    required int delay,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 180,
        decoration: AppTheme.cardDecoration(gradient),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 48)),
            const SizedBox(height: 12),
            Text(
              label,
              style: GoogleFonts.nunito(
                fontSize: 16,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 1.5,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              subtitle,
              style: GoogleFonts.nunito(
                fontSize: 13,
                color: Colors.white70,
              ),
            ),
          ],
        ),
      ),
    )
        .animate(delay: Duration(milliseconds: delay))
        .fadeIn(duration: 500.ms)
        .slideY(begin: 0.2, end: 0, duration: 500.ms, curve: Curves.easeOut);
  }

  Widget _buildRandomButton() {
    return GestureDetector(
      onTap: () {
        final random = Random();
        if (random.nextBool()) {
          _pickTruth();
        } else {
          _pickDare();
        }
      },
      child: Container(
        width: double.infinity,
        height: 56,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.1),
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: Colors.white30),
        ),
        child: Center(
          child: Text(
            '🎲  RANDOM',
            style: GoogleFonts.nunito(
              fontSize: 16,
              fontWeight: FontWeight.w800,
              color: Colors.white,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    )
        .animate(delay: 400.ms)
        .fadeIn(duration: 500.ms);
  }

  Widget _buildCardView() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          _buildFlipCard(),
          const SizedBox(height: 40),
          if (_isFlipped) _buildActionButtons(),
        ],
      ),
    );
  }

  Widget _buildFlipCard() {
    final card = _currentCard!;
    final gradient = card.type == CardType.truth
        ? AppTheme.truthGradient
        : AppTheme.dareGradient;
    final typeLabel =
        card.type == CardType.truth ? '💬 SỰ THẬT' : '🔥 THỬ THÁCH';

    return AnimatedBuilder(
      animation: _flipAnimation,
      builder: (context, child) {
        final angle = _flipAnimation.value * pi;
        final isShowingFront = angle < pi / 2;

        return Transform(
          alignment: Alignment.center,
          transform: Matrix4.identity()
            ..setEntry(3, 2, 0.001)
            ..rotateY(angle),
          child: isShowingFront
              ? _buildCardBack()
              : Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()..rotateY(pi),
                  child: _buildCardFront(card, gradient, typeLabel),
                ),
        );
      },
    );
  }

  Widget _buildCardBack() {
    return Container(
      width: double.infinity,
      height: 320,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF2D1515), Color(0xFF1A0A2D)],
        ),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.4),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '❤️‍🔥',
            style: const TextStyle(fontSize: 72),
          ),
          const SizedBox(height: 16),
          Text(
            'Truth or Dare',
            style: GoogleFonts.playfairDisplay(
              fontSize: 24,
              color: Colors.white54,
              fontStyle: FontStyle.italic,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardFront(
      GameCard card, LinearGradient gradient, String typeLabel) {
    return Container(
      width: double.infinity,
      height: 320,
      decoration: AppTheme.cardDecoration(gradient),
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            // Type badge
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                typeLabel,
                style: GoogleFonts.nunito(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),
            ),
            // Emoji
            Text(card.emoji, style: const TextStyle(fontSize: 48)),
            // Question text
            Text(
              card.content,
              style: GoogleFonts.nunito(
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: Colors.white,
                height: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            // Round indicator
            Text(
              'Vòng $_round',
              style: GoogleFonts.nunito(
                fontSize: 13,
                color: Colors.white54,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: _buildActionButton(
                label: '✅  Hoàn thành',
                color: const Color(0xFF1B5E20),
                borderColor: const Color(0xFF4CAF50),
                onTap: _nextRound,
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: _buildActionButton(
                label: '❌  Từ chối',
                color: const Color(0xFF7B1FA2),
                borderColor: const Color(0xFFAB47BC),
                onTap: _showPenalty,
              ),
            ),
          ],
        ),
        const SizedBox(height: 16),
        _buildNextRandomButton(),
      ],
    )
        .animate()
        .fadeIn(duration: 400.ms)
        .slideY(begin: 0.2, end: 0, duration: 400.ms);
  }

  Widget _buildActionButton({
    required String label,
    required Color color,
    required Color borderColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 56,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: borderColor.withOpacity(0.5)),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.4),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Center(
          child: Text(
            label,
            style: GoogleFonts.nunito(
              fontSize: 15,
              fontWeight: FontWeight.w700,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNextRandomButton() {
    return GestureDetector(
      onTap: () {
        final random = Random();
        if (random.nextBool()) {
          _pickTruth();
        } else {
          _pickDare();
        }
      },
      child: Container(
        width: double.infinity,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.white.withOpacity(0.08),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: Colors.white.withOpacity(0.2)),
        ),
        child: Center(
          child: Text(
            '🎲  Câu tiếp theo',
            style: GoogleFonts.nunito(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              color: Colors.white70,
            ),
          ),
        ),
      ),
    );
  }
}
