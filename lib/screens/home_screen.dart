import 'package:flutter/material.dart';

import '../models/math_question.dart';
import '../services/question_generator.dart';
import '../services/session_service.dart';
import '../widgets/app_card.dart';
import '../widgets/responsive_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.sessionService,
    required this.onLoggedOut,
  });

  final SessionService sessionService;
  final VoidCallback onLoggedOut;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _answerController = TextEditingController();
  final _questionGenerator = QuestionGenerator();

  late MathQuestion _question;
  bool _answeredCorrectly = false;
  String? _feedbackTitle;
  String? _feedbackBody;
  bool _isWrongAnswer = false;

  @override
  void initState() {
    super.initState();
    _question = _questionGenerator.generate();
  }

  @override
  void dispose() {
    _answerController.dispose();
    super.dispose();
  }

  void _submitAnswer() {
    FocusScope.of(context).unfocus();

    final submittedAnswer = int.tryParse(_answerController.text.trim());
    final isCorrect = submittedAnswer == _question.answer;

    setState(() {
      _answeredCorrectly = isCorrect;
      _isWrongAnswer = !isCorrect;
      _feedbackTitle = isCorrect ? 'Correct!' : 'Wrong Answer';
      _feedbackBody =
          isCorrect ? 'Thank you for your answer.' : 'Please try again.';
    });
  }

  void _nextQuestion() {
    setState(() {
      _question = _questionGenerator.generate();
      _answeredCorrectly = false;
      _isWrongAnswer = false;
      _feedbackTitle = null;
      _feedbackBody = null;
      _answerController.clear();
    });
  }

  Future<void> _logout() async {
    await widget.sessionService.clearLoginSession();

    if (!mounted) {
      return;
    }

    widget.onLoggedOut();
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      body: ResponsivePage(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    'Welcome Admin',
                    style: textTheme.headlineSmall?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
                IconButton.filledTonal(
                  tooltip: 'Logout',
                  onPressed: _logout,
                  icon: const Icon(Icons.logout_rounded),
                ),
              ],
            ),
            const SizedBox(height: 22),
            AppCard(
              padding: const EdgeInsets.all(28),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Question',
                    style: textTheme.titleMedium?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 14),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 260),
                    transitionBuilder: (child, animation) {
                      return FadeTransition(
                        opacity: animation,
                        child: ScaleTransition(
                          scale: Tween<double>(
                            begin: 0.98,
                            end: 1,
                          ).animate(animation),
                          child: child,
                        ),
                      );
                    },
                    child: Text(
                      _question.displayText,
                      key: ValueKey(_question.displayText),
                      textAlign: TextAlign.center,
                      style: textTheme.displaySmall?.copyWith(
                        fontWeight: FontWeight.w900,
                        color: colorScheme.primary,
                      ),
                    ),
                  ),
                  const SizedBox(height: 28),
                  TextField(
                    controller: _answerController,
                    enabled: !_answeredCorrectly,
                    keyboardType: TextInputType.number,
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) {
                      if (!_answeredCorrectly) {
                        _submitAnswer();
                      }
                    },
                    decoration: const InputDecoration(
                      labelText: 'Answer',
                      prefixIcon: Icon(Icons.edit_note_rounded),
                    ),
                  ),
                  const SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: _answeredCorrectly ? null : _submitAnswer,
                    icon: const Icon(Icons.check_circle_outline_rounded),
                    label: const Text('Submit'),
                  ),
                  const SizedBox(height: 22),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child:
                        _feedbackTitle == null
                            ? const SizedBox.shrink()
                            : _FeedbackPanel(
                              key: ValueKey(_feedbackTitle),
                              title: _feedbackTitle!,
                              body: _feedbackBody!,
                              isWrongAnswer: _isWrongAnswer,
                            ),
                  ),
                  if (_answeredCorrectly) ...[
                    const SizedBox(height: 18),
                    OutlinedButton.icon(
                      onPressed: _nextQuestion,
                      icon: const Icon(Icons.arrow_forward_rounded),
                      label: const Text('Next Question'),
                    ),
                  ],
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _FeedbackPanel extends StatelessWidget {
  const _FeedbackPanel({
    super.key,
    required this.title,
    required this.body,
    required this.isWrongAnswer,
  });

  final String title;
  final String body;
  final bool isWrongAnswer;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final backgroundColor =
        isWrongAnswer ? colorScheme.errorContainer : const Color(0xFFDDF4E7);
    final foregroundColor =
        isWrongAnswer ? colorScheme.onErrorContainer : const Color(0xFF0E5132);

    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            isWrongAnswer
                ? Icons.cancel_rounded
                : Icons.check_circle_rounded,
            color: foregroundColor,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: foregroundColor,
                    fontSize: 18,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  body,
                  style: TextStyle(
                    color: foregroundColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
