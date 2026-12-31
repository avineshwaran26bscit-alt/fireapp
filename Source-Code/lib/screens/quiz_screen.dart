import 'package:material_ui/material_ui.dart';

import '../models/fire_wise_data.dart';
import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({
    super.key,
    required this.bestScore,
    required this.onQuizCompleted,
  });

  final int bestScore;
  final ValueChanged<int> onQuizCompleted;

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _index = 0;
  int _score = 0;
  int? _selectedOption;
  bool _finished = false;

  void _selectOption(int optionIndex) {
    if (_selectedOption != null) return;
    final current = FireWiseData.quizQuestions[_index];
    setState(() {
      _selectedOption = optionIndex;
      if (optionIndex == current.correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_index < FireWiseData.quizQuestions.length - 1) {
      setState(() {
        _index++;
        _selectedOption = null;
      });
    } else {
      widget.onQuizCompleted(_score);
      setState(() => _finished = true);
    }
  }

  void _restart() {
    setState(() {
      _index = 0;
      _score = 0;
      _selectedOption = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = FireWiseData.quizQuestions;

    if (_finished) {
      final passed = _score >= (questions.length * 0.6).ceil();
      return Scaffold(
        appBar: AppBar(title: const Text('Safety Quiz')),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      passed ? Icons.verified_rounded : Icons.refresh_rounded,
                      size: 56,
                      color: passed ? AppTheme.safeGreen : AppTheme.amber,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      passed ? 'Great Job!' : 'Keep Practicing!',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'You scored $_score out of ${questions.length}.',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Best score: ${widget.bestScore > _score ? widget.bestScore : _score}/${questions.length}',
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 20),
                    FilledButton.icon(
                      onPressed: _restart,
                      icon: const Icon(Icons.replay_rounded),
                      label: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    }

    final current = questions[_index];
    final answered = _selectedOption != null;

    return Scaffold(
      appBar: AppBar(title: const Text('Safety Quiz')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Question ${_index + 1} of ${questions.length}'),
              Text(
                'Score: $_score',
                style: const TextStyle(fontWeight: FontWeight.w700),
              ),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(
            value: (_index + 1) / questions.length,
            minHeight: 8,
            borderRadius: BorderRadius.circular(8),
          ),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(
                current.question,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                      height: 1.35,
                    ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          ...current.options.asMap().entries.map((entry) {
            final idx = entry.key;
            final isCorrect = idx == current.correctIndex;
            final isSelected = idx == _selectedOption;

            Color? borderColor;
            IconData? trailingIcon;
            Color? iconColor;

            if (answered) {
              if (isCorrect) {
                borderColor = AppTheme.safeGreen;
                trailingIcon = Icons.check_circle_rounded;
                iconColor = AppTheme.safeGreen;
              } else if (isSelected) {
                borderColor = AppTheme.fireRed;
                trailingIcon = Icons.cancel_rounded;
                iconColor = AppTheme.fireRed;
              }
            }

            return Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Card(
                clipBehavior: Clip.antiAlias,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                  side: BorderSide(
                    color: borderColor ?? Theme.of(context).dividerColor,
                    width: borderColor != null ? 2 : 1,
                  ),
                ),
                child: ListTile(
                  title: Text(entry.value),
                  trailing: trailingIcon != null
                      ? Icon(trailingIcon, color: iconColor)
                      : null,
                  onTap: answered ? null : () => _selectOption(idx),
                ),
              ),
            );
          }),
          if (answered) ...[
            Card(
              color: (_selectedOption == current.correctIndex
                      ? AppTheme.safeGreen
                      : AppTheme.amber)
                  .withValues(alpha: 0.12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  current.explanation,
                  style: const TextStyle(height: 1.4),
                ),
              ),
            ),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: _next,
              child: Text(_index < questions.length - 1 ? 'Next Question' : 'See Results'),
            ),
          ],
        ],
      ),
    );
  }
}
