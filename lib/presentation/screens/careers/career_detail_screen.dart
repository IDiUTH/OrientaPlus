import 'package:flutter/material.dart';

import '../../../app/theme/app_colors.dart';
import '../../../core/constants/mock_career_details.dart';
import '../../../domain/entities/career.dart';
import '../../../domain/entities/career_fact.dart';
import '../../../domain/entities/quiz_question.dart';
import '../../widgets/drag_item_card.dart';
import '../../widgets/fact_chip.dart';
import '../../widgets/quiz_option_card.dart';
import 'widgets/career_game_tab.dart';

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
                expandedHeight: 200,
                pinned: true,
                backgroundColor: color,
                foregroundColor: Colors.white,
                elevation: 0,
                flexibleSpace: FlexibleSpaceBar(
                  collapseMode: CollapseMode.parallax,
                  background: Container(
                    color: color,
                    child: Stack(
                      children: [
                        Positioned.fill(
                          child: Container(
                            decoration: BoxDecoration(
                              color: color,
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  color,
                                  color.withOpacity(0.95),
                                ],
                              ),
                            ),
                          ),
                        ),
                        SafeArea(
                          bottom: false,
                          child: Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 50,
                              vertical: 32,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Container(
                                  width: 40,
                                  height: 40,
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Icon(
                                    _getCareerIcon(widget.career.iconName),
                                    color: Colors.white,
                                    size: 22,
                                  ),
                                ),
                                const SizedBox(height: 12),
                                Text(
                                  widget.career.area,
                                  maxLines: 1,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    letterSpacing: 0.3,
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  widget.career.title,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                    height: 1.1,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                bottom: PreferredSize(
                  preferredSize: const Size.fromHeight(56),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    child: Container(
                      height: 44,
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Colors.white.withOpacity(0.25),
                          width: 1.5,
                        ),
                      ),
                      child: TabBar(
                        indicatorSize: TabBarIndicatorSize.tab,
                        indicator: BoxDecoration(
                          color: Colors.white.withOpacity(0.98),
                          borderRadius: BorderRadius.circular(9),
                        ),
                        indicatorPadding: const EdgeInsets.all(4),
                        labelColor: color,
                        unselectedLabelColor: Colors.white.withOpacity(0.9),
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                          height: 1.0,
                        ),
                        unselectedLabelStyle: const TextStyle(
                          fontWeight: FontWeight.w600,
                          fontSize: 11,
                          height: 1.0,
                        ),
                        dividerColor: Colors.transparent,
                        tabs: const [
                          Tab(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('¿Sabías que...?'),
                            ),
                          ),
                          Tab(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('Reflexiona'),
                            ),
                          ),
                          Tab(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text('¡Juega!'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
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
              ),
              CareerGameTab(
              career: widget.career,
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

class _ReflectTab extends StatefulWidget {
  const _ReflectTab({
    required this.questions,
  });

  final List<QuizQuestion> questions;

  @override
  State<_ReflectTab> createState() => _ReflectTabState();
}

class _ReflectTabState extends State<_ReflectTab> {
  final Map<int, int> _selectedAnswers = {};
  bool _showResult = false;

  int get _totalScore {
    int score = 0;

    for (final entry in _selectedAnswers.entries) {
      final questionIndex = entry.key;
      final optionIndex = entry.value;

      if (questionIndex < widget.questions.length &&
          optionIndex < widget.questions[questionIndex].options.length) {
        score += widget.questions[questionIndex].options[optionIndex].points;
      }
    }

    return score;
  }

  String get _affinityMessage {
    final totalPossible = widget.questions.length * 10;

    if (widget.questions.isEmpty) {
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

  void _calculateResult() {
    if (_selectedAnswers.length != widget.questions.length) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Responde las 6 preguntas antes de ver tu resultado.'),
        ),
      );
      return;
    }

    setState(() {
      _showResult = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (widget.questions.isEmpty) {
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
        Text(
          'Responde las siguientes preguntas para conocer tu afinidad con esta carrera.',
          style: Theme.of(context).textTheme.bodyLarge,
        ),
        const SizedBox(height: 20),
        ...List.generate(widget.questions.length, (questionIndex) {
          final question = widget.questions[questionIndex];
          final selectedOption = _selectedAnswers[questionIndex];

          return Padding(
            padding: const EdgeInsets.only(bottom: 18),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Pregunta ${questionIndex + 1} de ${widget.questions.length}',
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
                            setState(() {
                              _selectedAnswers[questionIndex] = optionIndex;
                              _showResult = false;
                            });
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
        const SizedBox(height: 10),
        ElevatedButton(
          onPressed: _calculateResult,
          child: const Text('Ver resultado'),
        ),
        const SizedBox(height: 20),
        if (_showResult)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Tu resultado',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 10),
                  Text(
                    'Puntaje: $_totalScore / ${widget.questions.length * 10}',
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _affinityMessage,
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                ],
              ),
            ),
          ),
        const SizedBox(height: 30),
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
              height: 140,
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppColors.teal.withOpacity(0.08),
                borderRadius: BorderRadius.circular(20),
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
                          size: 38,
                          color: AppColors.teal,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Zona de misión',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 3),
                        Text(
                          'Suelta aquí los conceptos.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodySmall,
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