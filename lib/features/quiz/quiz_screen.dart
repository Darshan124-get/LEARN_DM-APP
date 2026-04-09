import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';
import '../../core/theme/app_theme.dart';
import '../../models/mcq_model.dart';
import '../../core/services/progress_service.dart';
import '../../core/services/analytics_service.dart';
import '../../ads/admob_service.dart';

class QuizScreen extends StatefulWidget {
  final String unitId;
  final String unitTitle;
  final List<McqModel> questions;

  const QuizScreen({
    super.key,
    required this.unitId,
    required this.unitTitle,
    required this.questions,
  });

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _currentIndex = 0;
  int _score = 0;
  int? _selectedOptionIndex;
  bool _isAnswered = false;
  late ConfettiController _confettiController;
  final AdmobService _admobService = AdmobService();
  final ProgressService _progressService = ProgressService();

  @override
  void initState() {
    super.initState();
    _confettiController = ConfettiController(duration: const Duration(seconds: 2));
    _admobService.loadInterstitialAd();
  }

  @override
  void dispose() {
    _confettiController.dispose();
    super.dispose();
  }

  void _handleOptionTap(int index) {
    if (_isAnswered) return;

    setState(() {
      _selectedOptionIndex = index;
      _isAnswered = true;
      if (index == widget.questions[_currentIndex].correctAnswerIndex) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (_currentIndex < widget.questions.length - 1) {
      setState(() {
        _currentIndex++;
        _selectedOptionIndex = null;
        _isAnswered = false;
      });
    } else {
      _finishQuiz();
    }
  }

  void _finishQuiz() {
    final int scorePercentage = ((_score / widget.questions.length) * 100).toInt();
    
    // Save score
    _progressService.saveQuizScore(widget.unitId, scorePercentage);

    AnalyticsService().logEvent(
      name: 'quiz_completed',
      parameters: {
        'unit_id': widget.unitId,
        'score': _score,
        'total_questions': widget.questions.length,
        'percentage': scorePercentage,
      },
    );
    
    if (_score >= widget.questions.length * 0.7) {
      _confettiController.play();
    }
    _showResultDialog();
  }

  void _showResultDialog() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => _QuizResultDialog(
        score: _score,
        totalQuestions: widget.questions.length,
        onBack: () {
          Navigator.pop(context); // Close dialog
          _admobService.showInterstitialAd(
            onDismissed: () => Navigator.pop(context), // Back to Unit
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final currentQuestion = widget.questions[_currentIndex];
    final progress = (_currentIndex + 1) / widget.questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF8FAFC),
      appBar: AppBar(
        title: Text(widget.unitTitle),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.close_rounded),
          onPressed: () {
            _admobService.showInterstitialAd(
              onDismissed: () => Navigator.pop(context),
            );
          },
        ),
      ),
      body: Stack(
        children: [
          Column(
            children: [
              _QuizProgressHeader(
                currentIndex: _currentIndex,
                totalQuestions: widget.questions.length,
                progress: progress,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _QuestionCard(question: currentQuestion.question),
                      const SizedBox(height: 32),
                      ...List.generate(currentQuestion.options.length, (index) {
                        return _OptionTile(
                          index: index,
                          optionText: currentQuestion.options[index],
                          isSelected: _selectedOptionIndex == index,
                          isCorrect: index == currentQuestion.correctAnswerIndex,
                          isAnswered: _isAnswered,
                          onTap: () => _handleOptionTap(index),
                        );
                      }),
                      if (_isAnswered)
                        _QuestionExplanation(explanation: currentQuestion.explanation),
                      const SizedBox(height: 100),
                    ],
                  ),
                ),
              ),
            ],
          ),
          Align(
            alignment: Alignment.topCenter,
            child: ConfettiWidget(
              confettiController: _confettiController,
              blastDirectionality: BlastDirectionality.explosive,
              shouldLoop: false,
              colors: const [
                Colors.green,
                Colors.blue,
                Colors.pink,
                Colors.orange,
                Colors.purple,
                AppTheme.primaryColor,
              ],
              createParticlePath: _drawStarPath,
            ),
          ),
        ],
      ),
      bottomSheet: _isAnswered
          ? _QuizBottomBar(
              currentIndex: _currentIndex,
              totalQuestions: widget.questions.length,
              onNext: _nextQuestion,
            )
          : null,
    );
  }
}

class _QuizProgressHeader extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;
  final double progress;

  const _QuizProgressHeader({
    required this.currentIndex,
    required this.totalQuestions,
    required this.progress,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Question ${currentIndex + 1} of $totalQuestions',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppTheme.subtitleColor,
                ),
              ),
              Text(
                '${(progress * 100).toInt()}%',
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: AppTheme.primaryColor,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          LinearProgressIndicator(
            value: progress,
            backgroundColor: AppTheme.primaryColor.withOpacity(0.1),
            valueColor: const AlwaysStoppedAnimation<Color>(AppTheme.primaryColor),
            borderRadius: BorderRadius.circular(10),
            minHeight: 8,
          ),
        ],
      ),
    );
  }
}

class _QuestionCard extends StatelessWidget {
  final String question;
  const _QuestionCard({required this.question});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Text(
        question,
        style: const TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: AppTheme.textColor,
          height: 1.4,
        ),
      ),
    );
  }
}

class _OptionTile extends StatelessWidget {
  final int index;
  final String optionText;
  final bool isSelected;
  final bool isCorrect;
  final bool isAnswered;
  final VoidCallback onTap;

  const _OptionTile({
    required this.index,
    required this.optionText,
    required this.isSelected,
    required this.isCorrect,
    required this.isAnswered,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    Color borderColor = Colors.black.withOpacity(0.05);
    Color bgColor = Colors.white;

    if (isAnswered) {
      if (isCorrect) {
        borderColor = const Color(0xFF10B981);
        bgColor = const Color(0xFFECFDF5);
      } else if (isSelected) {
        borderColor = const Color(0xFFEF4444);
        bgColor = const Color(0xFFFEF2F2);
      }
    } else if (isSelected) {
      borderColor = AppTheme.primaryColor;
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Row(
            children: [
              Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: bgColor == Colors.white
                      ? const Color(0xFFF1F5F9)
                      : Colors.white.withOpacity(0.5),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: isAnswered && isCorrect
                      ? const Icon(Icons.check_rounded, color: Color(0xFF10B981), size: 18)
                      : isAnswered && isSelected
                          ? const Icon(Icons.close_rounded, color: Color(0xFFEF4444), size: 18)
                          : Text(
                              String.fromCharCode(65 + index),
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: isSelected ? AppTheme.primaryColor : const Color(0xFF64748B),
                              ),
                            ),
                ),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Text(
                  optionText,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: isSelected ? AppTheme.textColor : const Color(0xFF475569),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuestionExplanation extends StatelessWidget {
  final String explanation;
  const _QuestionExplanation({required this.explanation});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 24),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppTheme.primaryColor.withOpacity(0.05),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: AppTheme.primaryColor.withOpacity(0.1)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(Icons.lightbulb_outline_rounded, color: AppTheme.primaryColor, size: 20),
                SizedBox(width: 8),
                Text(
                  'Explanation',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: AppTheme.primaryColor,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              explanation,
              style: const TextStyle(
                fontSize: 14,
                color: AppTheme.subtitleColor,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuizBottomBar extends StatelessWidget {
  final int currentIndex;
  final int totalQuestions;
  final VoidCallback onNext;

  const _QuizBottomBar({
    required this.currentIndex,
    required this.totalQuestions,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(color: Colors.black12, blurRadius: 10, offset: Offset(0, -2))
        ],
      ),
      child: ElevatedButton(
        onPressed: onNext,
        style: ElevatedButton.styleFrom(
          backgroundColor: AppTheme.primaryColor,
          minimumSize: const Size(double.infinity, 56),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        ),
        child: Text(
          currentIndex < totalQuestions - 1 ? 'Next Question' : 'View Results',
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
        ),
      ),
    );
  }
}

class _QuizResultDialog extends StatelessWidget {
  final int score;
  final int totalQuestions;
  final VoidCallback onBack;

  const _QuizResultDialog({
    required this.score,
    required this.totalQuestions,
    required this.onBack,
  });

  @override
  Widget build(BuildContext context) {
    final bool isExcellent = score == totalQuestions;
    final bool isGood = score > totalQuestions / 2;

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: const Text(
        'Quiz Completed!',
        textAlign: TextAlign.center,
        style: TextStyle(fontWeight: FontWeight.bold),
      ),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Icon(Icons.stars_rounded, color: AppTheme.primaryColor, size: 64),
          const SizedBox(height: 16),
          Text(
            'Your Score: $score / $totalQuestions',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 8),
          Text(
            isExcellent
                ? 'Perfect! You are a master!'
                : isGood
                    ? 'Great job! Keep learning.'
                    : 'Keep practicing to improve!',
            textAlign: TextAlign.center,
            style: const TextStyle(color: AppTheme.subtitleColor),
          ),
        ],
      ),
      actions: [
        Center(
          child: ElevatedButton(
            onPressed: onBack,
            style: ElevatedButton.styleFrom(
              backgroundColor: AppTheme.primaryColor,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 12),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text('Back to Unit'),
          ),
        ),
        const SizedBox(height: 12),
      ],
    );
  }
}

/// A custom Path to draw a star (Optimized for performance)
Path _drawStarPath(Size size) {
  // Method to convert degree to radians
  double degToRad(double deg) => deg * (3.1415926535897932 / 180.0);

  const numberOfPoints = 5;
  final halfWidth = size.width / 2;
  final externalRadius = halfWidth;
  final internalRadius = halfWidth / 2.5;
  final degreesPerStep = degToRad(360 / numberOfPoints);
  final halfDegreesPerStep = degreesPerStep / 2;
  final path = Path();
  final fullAngle = degToRad(360);
  path.moveTo(size.width, halfWidth);

  for (double step = 0; step < fullAngle; step += degreesPerStep) {
    path.lineTo(halfWidth + externalRadius * math.cos(step),
        halfWidth + externalRadius * math.sin(step));
    path.lineTo(halfWidth + internalRadius * math.cos(step + halfDegreesPerStep),
        halfWidth + internalRadius * math.sin(step + halfDegreesPerStep));
  }
  path.close();
  return path;
}
