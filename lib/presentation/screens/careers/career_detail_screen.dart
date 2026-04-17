import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/mock_career_details.dart';
import '../../../domain/entities/career.dart';
import '../../../domain/entities/career_fact.dart';
import '../../../domain/entities/quiz_question.dart';
import '../../widgets/drag_item_card.dart';
import '../../widgets/fact_chip.dart';
import '../../widgets/quiz_option_card.dart';

class CareerDetailScreen extends StatefulWidget {
  const CareerDetailScreen({
    super.key,
    required this.career,
  });

  final Career career;

  @override
  State<CareerDetailScreen> createState() => _CareerDetailScreenState();
}

class _CareerDetailScreenState extends State<CareerDetailScreen> {
  final Map<int, int> _selectedAnswers = {};
  final List<String> _matchedItems = [];

  CareerFact? get _careerFact => mockCareerFacts[widget.career.id];
  List<QuizQuestion> get _questions =>
      mockCareerQuestions[widget.career.id] ?? const [];
  List<String> get _dragItems => mockDragItems[widget.career.id] ?? const [];

  Color _parseColor(String hexColor) {
    final cleanHex = hexColor.replaceAll('#', '');
    return Color(int.parse('FF$cleanHex', radix: 16));
  }

  IconData _getCareerIcon(String iconName) {
    switch (iconName) {
      case 'computer':
        return Icons.computer_rounded;
      case 'medical':
        return Icons.medical_services_rounded;
      case 'gavel':
        return Icons.gavel_rounded;
      case 'architecture':
        return Icons.architecture_rounded;
      case 'psychology':
        return Icons.psychology_rounded;
      case 'campaign':
        return Icons.campaign_rounded;
      case 'palette':
        return Icons.palette_rounded;
      case 'business':
        return Icons.business_center_rounded;
      case 'calculate':
        return Icons.calculate_rounded;
      case 'article':
        return Icons.article_rounded;
      case 'health':
        return Icons.health_and_safety_rounded;
      case 'construction':
        return Icons.construction_rounded;
      case 'school':
        return Icons.school_rounded;
      case 'local_hospital':
        return Icons.local_hospital_rounded;
      case 'public':
        return Icons.public_rounded;
      case 'biotech':
        return Icons.biotech_rounded;
      case 'flight_takeoff':
        return Icons.flight_takeoff_rounded;
      case 'precision_manufacturing':
        return Icons.precision_manufacturing_rounded;
      case 'pets':
        return Icons.pets_rounded;
      case 'movie':
        return Icons.movie_rounded;
      default:
        return Icons.work_rounded;
    }
  }

  int get _totalScore {
    int score = 0;

    for (final entry in _selectedAnswers.entries) {
      final questionIndex = entry.key;
      final optionIndex = entry.value;

      if (questionIndex < _questions.length &&
          optionIndex < _questions[questionIndex].options.length) {
        score += _questions[questionIndex].options[optionIndex].points;
      }
    }

    return score;
  }

  String get _affinityMessage {
    final totalPossible = _questions.length * 10;

    if (_questions.isEmpty) {
      return 'Pronto agregaremos un test para esta carrera.';
    }

    if (_totalScore >= totalPossible * 0.8) {
      return 'Tienes una afinidad alta con esta carrera.';
    }

    if (_totalScore >= totalPossible * 0.5) {
      return 'Tienes una afinidad media con esta carrera.';
    }

    return 'Tu afinidad actual es inicial, pero puedes seguir explorando.';
  }

  @override
  Widget build(BuildContext context) {
    final color = _parseColor(widget.career.colorHex);

    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverAppBar(
                expandedHeight: 240,
                pinned: true,
                backgroundColor: color,
                foregroundColor: Colors.white,
                flexibleSpace: FlexibleSpaceBar(
                  titlePadding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                  title: Text(
                    widget.career.title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  background: Padding(
                    padding: const EdgeInsets.fromLTRB(20, 70, 20, 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: Colors.white.withOpacity(0.16),
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Icon(
                            _getCareerIcon(widget.career.iconName),
                            color: Colors.white,
                            size: 34,
                          ),
                        ),
                        const SizedBox(height: 18),
                        Text(
                          widget.career.area,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.career.description,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                bottom: const TabBar(
                  isScrollable: true,
                  tabs: [
                    Tab(text: '¿Sabías que...?'),
                    Tab(text: 'Reflexiona'),
                    Tab(text: '¡Juega!'),
                  ],
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              _DidYouKnowTab(
                careerFact: _careerFact,
              ),
              _ReflectTab(
                questions: _questions,
                selectedAnswers: _selectedAnswers,
                totalScore: _totalScore,
                affinityMessage: _affinityMessage,
                onSelectOption: (questionIndex, optionIndex) {
                  setState(() {
                    _selectedAnswers[questionIndex] = optionIndex;
                  });
                },
              ),
              _PlayTab(
                dragItems: _dragItems,
                matchedItems: _matchedItems,
                onAcceptItem: (item) {
                  if (_matchedItems.contains(item)) return;

                  setState(() {
                    _matchedItems.add(item);
                  });
                },
                onReset: () {
                  setState(() {
                    _matchedItems.clear();
                  });
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DidYouKnowTab extends StatelessWidget {
  const _DidYouKnowTab({
    required this.careerFact,
  });

  final CareerFact? careerFact;

  @override
  Widget build(BuildContext context) {
    if (careerFact == null) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Pronto agregaremos más información sobre esta carrera.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Datos curiosos',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 14),
        ...careerFact!.funFacts.map(
          (fact) => Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.lightbulb_rounded, color: AppColors.orange),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(fact),
                  ),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Salario promedio',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Row(
              children: [
                const Icon(
                  Icons.payments_rounded,
                  color: AppColors.teal,
                  size: 30,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    careerFact!.averageSalary,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 22),
        Text(
          'Estadísticas rápidas',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: careerFact!.stats
              .map(
                (stat) => FactChip(
                  label: stat,
                  icon: Icons.auto_graph_rounded,
                ),
              )
              .toList(),
        ),
      ],
    );
  }
}

class _ReflectTab extends StatelessWidget {
  const _ReflectTab({
    required this.questions,
    required this.selectedAnswers,
    required this.totalScore,
    required this.affinityMessage,
    required this.onSelectOption,
  });

  final List<QuizQuestion> questions;
  final Map<int, int> selectedAnswers;
  final int totalScore;
  final String affinityMessage;
  final void Function(int questionIndex, int optionIndex) onSelectOption;

  @override
  Widget build(BuildContext context) {
    if (questions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Pronto agregaremos preguntas de afinidad para esta carrera.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Tu afinidad actual',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                Text(
                  'Puntaje: $totalScore',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  affinityMessage,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        ...List.generate(questions.length, (questionIndex) {
          final question = questions[questionIndex];
          final selectedOption = selectedAnswers[questionIndex];

          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pregunta ${questionIndex + 1}',
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.teal,
                            fontWeight: FontWeight.w700,
                          ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      question.question,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 14),
                    ...List.generate(question.options.length, (optionIndex) {
                      final option = question.options[optionIndex];

                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: QuizOptionCard(
                          text: option.text,
                          isSelected: selectedOption == optionIndex,
                          onTap: () {
                            onSelectOption(questionIndex, optionIndex);
                          },
                        ),
                      );
                    }),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }
}

class _PlayTab extends StatelessWidget {
  const _PlayTab({
    required this.dragItems,
    required this.matchedItems,
    required this.onAcceptItem,
    required this.onReset,
  });

  final List<String> dragItems;
  final List<String> matchedItems;
  final void Function(String item) onAcceptItem;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    if (dragItems.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Pronto agregaremos un minijuego para esta carrera.',
            textAlign: TextAlign.center,
          ),
        ),
      );
    }

    final remainingItems =
        dragItems.where((item) => !matchedItems.contains(item)).toList();

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Text(
              'Arrastra los elementos relacionados con esta carrera hacia la zona de misión.',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        const SizedBox(height: 18),
        DragTarget<String>(
          onAcceptWithDetails: (details) {
            onAcceptItem(details.data);
          },
          builder: (context, candidateData, rejectedData) {
            return AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              height: 170,
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: AppColors.teal.withOpacity(0.08),
                borderRadius: BorderRadius.circular(24),
                border: Border.all(
                  color: AppColors.teal,
                  width: 2,
                ),
              ),
              child: matchedItems.isEmpty
                  ? Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.flag_rounded,
                          size: 46,
                          color: AppColors.teal,
                        ),
                        const SizedBox(height: 10),
                        Text(
                          'Zona de misión',
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Suelta aquí los conceptos correctos.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    )
                  : Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: matchedItems
                          .map((item) => DragItemCard(label: item))
                          .toList(),
                    ),
            );
          },
        ),
        const SizedBox(height: 20),
        Text(
          'Elementos disponibles',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 14),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: remainingItems.map((item) {
            return Draggable<String>(
              data: item,
              feedback: Material(
                color: Colors.transparent,
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 160),
                  child: DragItemCard(label: item),
                ),
              ),
              childWhenDragging: Opacity(
                opacity: 0.35,
                child: DragItemCard(label: item),
              ),
              child: DragItemCard(label: item),
            );
          }).toList(),
        ),
        const SizedBox(height: 24),
        OutlinedButton.icon(
          onPressed: onReset,
          icon: const Icon(Icons.refresh_rounded),
          label: const Text('Reiniciar minijuego'),
        ),
      ],
    );
  }
}