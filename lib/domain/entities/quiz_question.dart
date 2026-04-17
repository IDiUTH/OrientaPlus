class QuizQuestion {
  const QuizQuestion({
    required this.question,
    required this.options,
  });

  final String question;
  final List<QuizOption> options;
}

class QuizOption {
  const QuizOption({
    required this.text,
    required this.points,
  });

  final String text;
  final int points;
}