import 'dart:math';
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../domain/entities/career.dart';

class CareerGameTab extends StatelessWidget {
  const CareerGameTab({
    super.key,
    required this.career,
  });

  final Career career;

  @override
  Widget build(BuildContext context) {
    switch (career.id) {
      case '1':
        return const _ComputerEngineeringGame();
      case '2':
        return const _MedicineGame();
      case '3':
        return const _LawGame();
      case '4':
        return const _ArchitectureGame();
      case '19':
        return const _VeterinaryGame();
      case '12':
        return const _CivilEngineeringGame();
      case '5':
        return const _PsychologyGame();
      case '7':
        return const _GraphicDesignGame();
      case '8':
        return const _BusinessAdminGame();
      case '9':
        return const _AccountingGame();
      default:
        return const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Pronto agregaremos un juego interactivo para esta carrera.',
              textAlign: TextAlign.center,
            ),
          ),
        );
    }
  }
}

// ─────────────────────────────────────────────
// 💻 INGENIERÍA EN COMPUTACIÓN
// Ensambla una PC arrastrando componentes a sus slots
// ─────────────────────────────────────────────

class _ComputerPart {
  final String name;
  final String emoji;
  final String slot; // where it belongs
  final String description;

  const _ComputerPart({
    required this.name,
    required this.emoji,
    required this.slot,
    required this.description,
  });
}

class _ComputerEngineeringGame extends StatefulWidget {
  const _ComputerEngineeringGame();

  @override
  State<_ComputerEngineeringGame> createState() =>
      _ComputerEngineeringGameState();
}

class _ComputerEngineeringGameState extends State<_ComputerEngineeringGame> {
  static const List<_ComputerPart> _allParts = [
    _ComputerPart(
        name: 'CPU',
        emoji: '🔲',
        slot: 'Procesador',
        description: 'Cerebro del computador'),
    _ComputerPart(
        name: 'RAM',
        emoji: '🟩',
        slot: 'Memoria RAM',
        description: 'Memoria de acceso rápido'),
    _ComputerPart(
        name: 'GPU',
        emoji: '🎮',
        slot: 'Tarjeta de Video',
        description: 'Procesa gráficos'),
    _ComputerPart(
        name: 'SSD',
        emoji: '💾',
        slot: 'Almacenamiento',
        description: 'Guarda datos permanentemente'),
    _ComputerPart(
        name: 'PSU',
        emoji: '⚡',
        slot: 'Fuente de Poder',
        description: 'Suministra electricidad'),
    _ComputerPart(
        name: 'Motherboard',
        emoji: '🟦',
        slot: 'Placa Madre',
        description: 'Conecta todos los componentes'),
  ];

  final List<String> _slots = [
    'Procesador',
    'Memoria RAM',
    'Tarjeta de Video',
    'Almacenamiento',
    'Fuente de Poder',
    'Placa Madre',
  ];

  late List<_ComputerPart> _availableParts;
  final Map<String, _ComputerPart?> _slotContent = {};
  String _feedback = '';
  bool _isComplete = false;
  int _score = 0;
  int _errors = 0;

  @override
  void initState() {
    super.initState();
    _resetGame();
  }

  void _resetGame() {
    _availableParts = List.from(_allParts)..shuffle(Random());
    for (final slot in _slots) {
      _slotContent[slot] = null;
    }
    _feedback = '';
    _isComplete = false;
    _score = 0;
    _errors = 0;
  }

  void _dropPart(_ComputerPart part, String slot) {
    setState(() {
      if (part.slot == slot) {
        // Correct placement
        _slotContent[slot] = part;
        _availableParts.remove(part);
        _score++;
        _feedback =
            '✅ ¡Correcto! ${part.name} va en ${slot}. ${part.description}.';
        if (_availableParts.isEmpty) {
          _isComplete = true;
          _feedback =
              '🎉 ¡PC ensamblada! Colocaste $_score componentes con $_errors error${_errors == 1 ? '' : 's'}.';
        }
      } else {
        _errors++;
        _feedback =
            '❌ ${part.name} no va aquí. Pista: ${part.description}.';
      }
    });
  }

  void _removePart(String slot) {
    setState(() {
      final part = _slotContent[slot];
      if (part != null) {
        _availableParts.add(part);
        _slotContent[slot] = null;
        _feedback = '';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        // Header
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(16),
          color: theme.colorScheme.primaryContainer.withOpacity(0.3),
          child: Column(
            children: [
              Text('🖥️ Ensambla tu PC',
                  style: theme.textTheme.titleLarge
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text('Arrastra cada componente al slot correcto',
                  style: theme.textTheme.bodyMedium),
              const SizedBox(height: 8),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _StatChip(
                      icon: Icons.check_circle_outline,
                      label: 'Correctos',
                      value: '$_score',
                      color: AppColors.success),
                  const SizedBox(width: 12),
                  _StatChip(
                      icon: Icons.cancel_outlined,
                      label: 'Errores',
                      value: '$_errors',
                      color: AppColors.orange),
                ],
              ),
            ],
          ),
        ),

        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Available parts
                if (_availableParts.isNotEmpty) ...[
                  Text('Componentes disponibles:',
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.w600)),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _availableParts.map((part) {
                      return Draggable<_ComputerPart>(
                        data: part,
                        feedback: Material(
                          elevation: 8,
                          borderRadius: BorderRadius.circular(12),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 10),
                            decoration: BoxDecoration(
                              color: theme.colorScheme.primary,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text('${part.emoji} ${part.name}',
                                style:
                                    const TextStyle(color: Colors.white)),
                          ),
                        ),
                        childWhenDragging: Opacity(
                          opacity: 0.3,
                          child: _PartChip(part: part),
                        ),
                        child: _PartChip(part: part),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                ],

                // Slots
                Text('Slots de la PC:',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 8),
                ...(_slots.map((slot) {
                  final content = _slotContent[slot];
                  return DragTarget<_ComputerPart>(
                    onAcceptWithDetails: (details) =>
                        _dropPart(details.data, slot),
                    builder: (context, candidateData, rejectedData) {
                      final isHovering = candidateData.isNotEmpty;
                      return GestureDetector(
                        onTap:
                            content != null ? () => _removePart(slot) : null,
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          margin: const EdgeInsets.only(bottom: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: isHovering
                                  ? theme.colorScheme.primary
                                  : content != null
                                      ? AppColors.success
                                      : theme.dividerColor,
                              width: isHovering ? 2 : 1.5,
                            ),
                            color: isHovering
                                ? theme.colorScheme.primary.withOpacity(0.1)
                                : content != null
                                    ? AppColors.success.withOpacity(0.08)
                                    : theme.cardColor,
                          ),
                          child: Row(
                            children: [
                              Icon(
                                content != null
                                    ? Icons.check_circle_rounded
                                    : Icons.memory_rounded,
                                color: content != null
                                    ? AppColors.success
                                    : theme.hintColor,
                                size: 20,
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(slot,
                                        style: theme.textTheme.bodySmall
                                            ?.copyWith(
                                                color: theme.hintColor)),
                                    if (content != null)
                                      Text(
                                          '${content.emoji} ${content.name}',
                                          style: theme.textTheme.bodyMedium
                                              ?.copyWith(
                                                  fontWeight:
                                                      FontWeight.w600)),
                                    if (content == null)
                                      Text('Suelta aquí...',
                                          style: theme.textTheme.bodySmall
                                              ?.copyWith(
                                                  color: theme.hintColor
                                                      .withOpacity(0.6))),
                                  ],
                                ),
                              ),
                              if (content != null)
                                Icon(Icons.touch_app_rounded,
                                    size: 16, color: theme.hintColor),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                })),

                // Feedback
                if (_feedback.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: _feedback.startsWith('✅') || _isComplete
                          ? AppColors.success.withOpacity(0.12)
                          : AppColors.orange.withOpacity(0.12),
                    ),
                    child: Text(_feedback,
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.w500,
                          color: _feedback.startsWith('✅') || _isComplete
                              ? AppColors.success
                              : AppColors.orange,
                        )),
                  ),
                ],

                const SizedBox(height: 16),
                Center(
                  child: OutlinedButton.icon(
                    onPressed: () => setState(_resetGame),
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Nuevo intento'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _PartChip extends StatelessWidget {
  final _ComputerPart part;
  const _PartChip({required this.part});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Theme.of(context).colorScheme.primary),
        color:
            Theme.of(context).colorScheme.primary.withOpacity(0.08),
      ),
      child: Text('${part.emoji} ${part.name}',
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(fontWeight: FontWeight.w600)),
    );
  }
}

class _StatChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _StatChip({
    required this.icon,
    required this.label,
    required this.value,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 16, color: color),
        const SizedBox(width: 4),
        Text('$label: ',
            style: Theme.of(context).textTheme.bodySmall),
        Text(value,
            style: Theme.of(context)
                .textTheme
                .bodySmall
                ?.copyWith(
                    fontWeight: FontWeight.bold, color: color)),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🏥 MEDICINA — Diagnóstico clínico con casos aleatorios
// ─────────────────────────────────────────────

class _MedicalCase {
  final String title;
  final String patient;
  final List<String> symptoms;
  final List<String> options;
  final int correctIndex;
  final String explanation;

  const _MedicalCase({
    required this.title,
    required this.patient,
    required this.symptoms,
    required this.options,
    required this.correctIndex,
    required this.explanation,
  });
}

class _MedicineGame extends StatefulWidget {
  const _MedicineGame();

  @override
  State<_MedicineGame> createState() => _MedicineGameState();
}

class _MedicineGameState extends State<_MedicineGame> {
  static const List<_MedicalCase> _cases = [
    _MedicalCase(
      title: 'Caso de Urgencia',
      patient: 'Hombre, 45 años',
      symptoms: ['Dolor en el pecho', 'Sudoración fría', 'Dificultad al respirar', 'Brazo izquierdo entumecido'],
      options: ['Darle agua y descanso', 'Llamar emergencias y aplicar RCP si es necesario', 'Recetarle analgésicos', 'Esperar a que mejore solo'],
      correctIndex: 1,
      explanation: 'Los síntomas indican posible infarto. La acción inmediata es llamar emergencias. Cada minuto cuenta.',
    ),
    _MedicalCase(
      title: 'Pediatría',
      patient: 'Niña, 5 años',
      symptoms: ['Fiebre de 39°C', 'Manchas rojas en la piel', 'Picazón intensa', 'Sin apetito'],
      options: ['Varicela — Aislar y aplicar loción calmante', 'Alergia — Darle antihistamínico', 'Sarampión — Hospitalizar de inmediato', 'Calor excesivo — Baño frío'],
      correctIndex: 0,
      explanation: 'Las manchas con picazón intensa y fiebre en un niño sugieren varicela. Se recomienda aislamiento y tratamiento sintomático.',
    ),
    _MedicalCase(
      title: 'Consulta General',
      patient: 'Mujer, 30 años',
      symptoms: ['Dolor de cabeza persistente 3 días', 'Sensibilidad a la luz', 'Náuseas', 'Sin fiebre'],
      options: ['Meningitis — Hospitalización urgente', 'Migraña — Analgésicos y descanso en oscuridad', 'Gripe — Antibióticos', 'Estrés — Solo relajarse'],
      correctIndex: 1,
      explanation: 'La combinación de cefalea, fotofobia y náuseas sin fiebre es típica de migraña. El tratamiento: analgésicos y ambiente oscuro y tranquilo.',
    ),
    _MedicalCase(
      title: 'Traumatología',
      patient: 'Joven, 22 años, accidente deportivo',
      symptoms: ['Tobillo inflamado', 'Dolor al apoyar el pie', 'Moretón visible', 'No puede caminar'],
      options: ['Fractura — Inmovilizar y radiografía urgente', 'Esguince leve — Calor local', 'Calambres — Masaje y agua', 'Nada grave — Continuar el deporte'],
      correctIndex: 0,
      explanation: 'La incapacidad de apoyar el pie con moretón sugiere fractura. Se requiere inmovilización y radiografía para confirmar.',
    ),
  ];

  int _caseIndex = 0;
  int? _selectedOption;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _MedicalCase get _current => _cases[_caseIndex];

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == _current.correctIndex) _score++;
    });
  }

  void _nextCase() {
    if (_caseIndex < _cases.length - 1) {
      setState(() {
        _caseIndex++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() {
    setState(() {
      _caseIndex = 0;
      _selectedOption = null;
      _answered = false;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _cases.length,
        emoji: _score >= 3 ? '🏆' : _score >= 2 ? '👍' : '📚',
        message: _score >= 3
            ? '¡Excelente criterio clínico! Serías un gran médico.'
            : _score >= 2
                ? 'Buen desempeño. Sigue estudiando los casos.'
                : 'Necesitas repasar más. ¡Inténtalo de nuevo!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        // Progress bar
        LinearProgressIndicator(
          value: (_caseIndex + (_answered ? 1 : 0)) / _cases.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.success),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Caso ${_caseIndex + 1} de ${_cases.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Case header
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color(0xFF0EA5E9).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: const Color(0xFF0EA5E9).withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('🏥', style: TextStyle(fontSize: 22)),
                          const SizedBox(width: 8),
                          Text(_current.title,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text('👤 ${_current.patient}',
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: theme.hintColor)),
                      const SizedBox(height: 12),
                      Text('Síntomas presentados:',
                          style: theme.textTheme.labelMedium
                              ?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      ..._current.symptoms.map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              children: [
                                const Icon(Icons.circle,
                                    size: 6, color: Color(0xFF0EA5E9)),
                                const SizedBox(width: 8),
                                Text(s, style: theme.textTheme.bodyMedium),
                              ],
                            ),
                          )),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Text('¿Cuál es el diagnóstico y acción correcta?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),

                // Options
                ..._current.options.asMap().entries.map((entry) {
                  final i = entry.key;
                  final opt = entry.value;
                  Color? color;
                  IconData? icon;

                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.check_circle_rounded;
                    } else if (i == _selectedOption) {
                      color = AppColors.orange;
                      icon = Icons.cancel_rounded;
                    }
                  }

                  return GestureDetector(
                    onTap: () => _selectOption(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: color ?? theme.dividerColor,
                          width: color != null ? 2 : 1,
                        ),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(
                        children: [
                          if (icon != null)
                            Icon(icon, color: color, size: 20)
                          else
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.dividerColor,
                              child: Text('${i + 1}',
                                  style: theme.textTheme.labelSmall),
                            ),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Text(opt,
                                  style: theme.textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  );
                }),

                // Explanation
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: theme.colorScheme.surfaceVariant,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text('💡', style: TextStyle(fontSize: 18)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(_current.explanation,
                              style: theme.textTheme.bodySmall),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _nextCase,
                      icon: Icon(_caseIndex < _cases.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_caseIndex < _cases.length - 1
                          ? 'Siguiente caso'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// ⚖️ LEYES — Juicio simulado con casos múltiples
// ─────────────────────────────────────────────

class _LegalCase {
  final String title;
  final String scenario;
  final String context;
  final List<String> options;
  final int correctIndex;
  final String article;
  final String explanation;

  const _LegalCase({
    required this.title,
    required this.scenario,
    required this.context,
    required this.options,
    required this.correctIndex,
    required this.article,
    required this.explanation,
  });
}

class _LawGame extends StatefulWidget {
  const _LawGame();

  @override
  State<_LawGame> createState() => _LawGameState();
}

class _LawGameState extends State<_LawGame> {
  static const List<_LegalCase> _cases = [
    _LegalCase(
      title: 'Derecho Contractual',
      scenario: 'Una persona firma un contrato sin leerlo y luego descubre una cláusula que le cobra el doble.',
      context: '⚖️ El contrato fue firmado libremente, sin presión.',
      options: [
        'Ignorar la cláusula y no pagar',
        'Buscar asesoría legal y revisar si la cláusula es abusiva',
        'Romper el contrato sin avisar',
        'Demandar sin pruebas',
      ],
      correctIndex: 1,
      article: 'Art. 1550 Código Civil — Vicios del consentimiento',
      explanation: 'Una cláusula abusiva puede ser impugnable. Lo correcto es buscar asesoría legal para determinar si procede una acción de nulidad.',
    ),
    _LegalCase(
      title: 'Derecho Penal',
      scenario: 'Detienen a una persona sin mostrarle una orden de arresto ni explicarle los motivos.',
      context: '🚔 La detención ocurrió en lugar público.',
      options: [
        'Aceptar la detención sin decir nada',
        'Resistirse físicamente a los agentes',
        'Exigir ver la orden y solicitar un abogado de inmediato',
        'Llamar a amigos para que lo liberen',
      ],
      correctIndex: 2,
      article: 'Art. 84 Constitución — Derecho a la defensa y al debido proceso',
      explanation: 'Toda persona tiene derecho a conocer los motivos de su arresto y a contar con asistencia legal. Resistirse físicamente puede agravar la situación.',
    ),
    _LegalCase(
      title: 'Derecho Laboral',
      scenario: 'Una empleada es despedida el día después de notificar su embarazo a la empresa.',
      context: '👩‍💼 Llevaba 2 años trabajando en la empresa.',
      options: [
        'Aceptar el despido sin reclamar',
        'Presentar una denuncia por despido injustificado con fuero de maternidad',
        'Volver al trabajo sin avisar',
        'Insultar públicamente a la empresa',
      ],
      correctIndex: 1,
      article: 'Fuero de maternidad — Código del Trabajo',
      explanation: 'El fuero de maternidad protege a la trabajadora de ser despedida durante el embarazo. El despido puede declararse nulo y exige reincorporación o indemnización.',
    ),
    _LegalCase(
      title: 'Derecho Civil',
      scenario: 'Un vendedor entrega un producto defectuoso y se niega a devolverlo o cambiarlo.',
      context: '🛍️ La compra fue realizada hace 5 días con factura.',
      options: [
        'Quedarse con el producto defectuoso',
        'Romper el producto enfrente del vendedor',
        'Exigir cambio o reembolso amparado en la Ley del Consumidor',
        'Dejar una mala reseña y olvidarse',
      ],
      correctIndex: 2,
      article: 'Ley de Protección al Consumidor — Garantías legales',
      explanation: 'El consumidor tiene derecho a garantía de calidad. Con la factura como prueba, puede exigir cambio, reparación o reembolso ante la autoridad competente.',
    ),
  ];

  int _caseIndex = 0;
  int? _selectedOption;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _LegalCase get _current => _cases[_caseIndex];

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == _current.correctIndex) _score++;
    });
  }

  void _nextCase() {
    if (_caseIndex < _cases.length - 1) {
      setState(() {
        _caseIndex++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() {
    setState(() {
      _caseIndex = 0;
      _selectedOption = null;
      _answered = false;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _cases.length,
        emoji: _score >= 3 ? '⚖️' : _score >= 2 ? '📜' : '📚',
        message: _score >= 3
            ? '¡Excelente criterio jurídico! Tienes madera de abogado.'
            : _score >= 2
                ? 'Buen desempeño. Estudia más jurisprudencia.'
                : 'Necesitas reforzar tus bases legales. ¡Vuelve a intentarlo!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_caseIndex + (_answered ? 1 : 0)) / _cases.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor:
              const AlwaysStoppedAnimation<Color>(Color(0xFF7C3AED)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Caso ${_caseIndex + 1} de ${_cases.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Case card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        const Color(0xFF7C3AED).withOpacity(0.08),
                        const Color(0xFF4F46E5).withOpacity(0.05),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(
                        color: const Color(0xFF7C3AED).withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Text('⚖️', style: TextStyle(fontSize: 22)),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(_current.title,
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(_current.scenario,
                          style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 6),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(_current.context,
                            style: theme.textTheme.bodySmall),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Text('¿Cuál es la acción legalmente correcta?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),

                // Options
                ..._current.options.asMap().entries.map((entry) {
                  final i = entry.key;
                  final opt = entry.value;
                  Color? color;
                  IconData? icon;

                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.gavel_rounded;
                    } else if (i == _selectedOption) {
                      color = AppColors.orange;
                      icon = Icons.close_rounded;
                    }
                  }

                  return GestureDetector(
                    onTap: () => _selectOption(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: color ?? theme.dividerColor,
                          width: color != null ? 2 : 1,
                        ),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(
                        children: [
                          if (icon != null)
                            Icon(icon, color: color, size: 20)
                          else
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.dividerColor,
                              child: Text('${i + 1}',
                                  style: theme.textTheme.labelSmall),
                            ),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Text(opt,
                                  style: theme.textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  );
                }),

                // Explanation
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: const Color(0xFF7C3AED).withOpacity(0.07),
                      border: Border.all(
                          color: const Color(0xFF7C3AED).withOpacity(0.2)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Icon(Icons.menu_book_rounded,
                                size: 16, color: Color(0xFF7C3AED)),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(_current.article,
                                  style: theme.textTheme.labelSmall?.copyWith(
                                      color: const Color(0xFF7C3AED),
                                      fontWeight: FontWeight.w600)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 8),
                        Text(_current.explanation,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _nextCase,
                      icon: Icon(_caseIndex < _cases.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_caseIndex < _cases.length - 1
                          ? 'Siguiente caso'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🏛️ ARQUITECTURA — Gestión de proyecto con presupuesto
// ─────────────────────────────────────────────

class _ArchTask {
  final String name;
  final String emoji;
  final int cost;
  final bool required;
  final String description;

  const _ArchTask({
    required this.name,
    required this.emoji,
    required this.cost,
    required this.required,
    required this.description,
  });
}

class _ArchitectureGame extends StatefulWidget {
  const _ArchitectureGame();

  @override
  State<_ArchitectureGame> createState() => _ArchitectureGameState();
}

class _ArchitectureGameState extends State<_ArchitectureGame> {
  static const int _totalBudget = 100;

  static const List<_ArchTask> _tasks = [
    _ArchTask(name: 'Levantamiento topográfico', emoji: '📐', cost: 10, required: true, description: 'Estudio del terreno'),
    _ArchTask(name: 'Diseño arquitectónico', emoji: '✏️', cost: 20, required: true, description: 'Planos y renders'),
    _ArchTask(name: 'Estudio de suelos', emoji: '🔬', cost: 15, required: true, description: 'Análisis geotécnico'),
    _ArchTask(name: 'Cimentación', emoji: '🪨', cost: 25, required: true, description: 'Base estructural'),
    _ArchTask(name: 'Estructura y paredes', emoji: '🧱', cost: 20, required: true, description: 'Armado principal'),
    _ArchTask(name: 'Instalaciones eléctricas', emoji: '⚡', cost: 10, required: false, description: 'Cableado interno'),
    _ArchTask(name: 'Acabados interiores', emoji: '🎨', cost: 8, required: false, description: 'Pintura y detalles'),
    _ArchTask(name: 'Jardines y exteriores', emoji: '🌿', cost: 5, required: false, description: 'Áreas verdes'),
  ];

  final Set<int> _selected = {};
  bool _submitted = false;

  int get _spent =>
      _selected.fold(0, (sum, i) => sum + _tasks[i].cost);

  int get _remaining => _totalBudget - _spent;

  List<String> get _errors {
    final errors = <String>[];
    if (_remaining < 0) errors.add('Presupuesto excedido en \$${_remaining.abs()}k');
    for (int i = 0; i < _tasks.length; i++) {
      if (_tasks[i].required && !_selected.contains(i)) {
        errors.add('Falta fase obligatoria: ${_tasks[i].name}');
      }
    }
    return errors;
  }

  void _toggle(int i) {
    if (_submitted) return;
    final task = _tasks[i];
    setState(() {
      if (_selected.contains(i)) {
        _selected.remove(i);
      } else {
        if (_spent + task.cost <= _totalBudget) {
          _selected.add(i);
        }
      }
    });
  }

  void _submit() => setState(() => _submitted = true);

  void _reset() {
    setState(() {
      _selected.clear();
      _submitted = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final errors = _errors;
    final isValid = errors.isEmpty && _selected.isNotEmpty;

    return Column(
      children: [
        // Budget bar
        Container(
          padding: const EdgeInsets.all(16),
          color: theme.colorScheme.surfaceVariant.withOpacity(0.5),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('🏗️ Presupuesto: \$${_totalBudget}k',
                      style: theme.textTheme.titleSmall
                          ?.copyWith(fontWeight: FontWeight.bold)),
                  Text(
                    'Disponible: \$${_remaining}k',
                    style: theme.textTheme.titleSmall?.copyWith(
                      color: _remaining < 0
                          ? AppColors.orange
                          : AppColors.success,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(4),
                child: LinearProgressIndicator(
                  value: (_spent / _totalBudget).clamp(0.0, 1.0),
                  minHeight: 10,
                  backgroundColor: theme.dividerColor,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    _remaining < 0 ? AppColors.orange : const Color(0xFFF59E0B),
                  ),
                ),
              ),
            ],
          ),
        ),

        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              Text('Selecciona las fases del proyecto',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(
                'Las fases 🔴 son obligatorias. Administra bien tu presupuesto.',
                style: theme.textTheme.bodySmall
                    ?.copyWith(color: theme.hintColor),
              ),
              const SizedBox(height: 14),

              ..._tasks.asMap().entries.map((entry) {
                final i = entry.key;
                final task = entry.value;
                final selected = _selected.contains(i);
                final canAfford = _spent + task.cost <= _totalBudget;

                return GestureDetector(
                  onTap: () => _toggle(i),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    margin: const EdgeInsets.only(bottom: 10),
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: selected
                            ? const Color(0xFFF59E0B)
                            : (!canAfford && !selected)
                                ? theme.dividerColor.withOpacity(0.5)
                                : theme.dividerColor,
                        width: selected ? 2 : 1,
                      ),
                      color: selected
                          ? const Color(0xFFF59E0B).withOpacity(0.1)
                          : (!canAfford && !selected)
                              ? theme.disabledColor.withOpacity(0.05)
                              : theme.cardColor,
                    ),
                    child: Row(
                      children: [
                        Text(task.emoji,
                            style: const TextStyle(fontSize: 22)),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                    child: Text(task.name,
                                        style: theme.textTheme.bodyMedium
                                            ?.copyWith(
                                                fontWeight:
                                                    FontWeight.w600)),
                                  ),
                                  if (task.required)
                                    Container(
                                      margin: const EdgeInsets.only(left: 6),
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 6, vertical: 2),
                                      decoration: BoxDecoration(
                                        color:
                                            AppColors.orange.withOpacity(0.15),
                                        borderRadius:
                                            BorderRadius.circular(6),
                                      ),
                                      child: Text('Obligatoria',
                                          style: TextStyle(
                                              fontSize: 10,
                                              color: AppColors.orange,
                                              fontWeight: FontWeight.w600)),
                                    ),
                                ],
                              ),
                              Text(task.description,
                                  style: theme.textTheme.bodySmall),
                            ],
                          ),
                        ),
                        const SizedBox(width: 10),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text('\$${task.cost}k',
                                style: theme.textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                    color: selected
                                        ? const Color(0xFFF59E0B)
                                        : null)),
                            Checkbox(
                              value: selected,
                              onChanged: (_) => _toggle(i),
                              activeColor: const Color(0xFFF59E0B),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                );
              }),

              // Result after submit
              if (_submitted) ...[
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: isValid
                        ? AppColors.success.withOpacity(0.1)
                        : AppColors.orange.withOpacity(0.1),
                    border: Border.all(
                        color: isValid
                            ? AppColors.success
                            : AppColors.orange),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        isValid
                            ? '🏆 ¡Proyecto aprobado! Gestionaste el presupuesto correctamente.'
                            : '⚠️ El proyecto tiene problemas:',
                        style: theme.textTheme.bodyMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isValid
                              ? AppColors.success
                              : AppColors.orange,
                        ),
                      ),
                      if (!isValid) ...[
                        const SizedBox(height: 8),
                        ...errors.map((e) => Padding(
                              padding: const EdgeInsets.only(top: 4),
                              child: Row(
                                children: [
                                  Icon(Icons.error_outline,
                                      size: 16,
                                      color: AppColors.orange),
                                  const SizedBox(width: 6),
                                  Expanded(
                                      child: Text(e,
                                          style:
                                              theme.textTheme.bodySmall)),
                                ],
                              ),
                            )),
                      ],
                    ],
                  ),
                ),
              ],

              const SizedBox(height: 12),
              if (!_submitted)
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _selected.isEmpty ? null : _submit,
                    icon: const Icon(Icons.architecture_rounded),
                    label: const Text('Presentar proyecto'),
                  ),
                )
              else
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _reset,
                    icon: const Icon(Icons.refresh_rounded),
                    label: const Text('Nuevo proyecto'),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🐾 VETERINARIA — Diagnóstico de animal
// ─────────────────────────────────────────────

class _VetCase {
  final String animal;
  final String animalEmoji;
  final List<String> symptoms;
  final List<String> options;
  final int correctIndex;
  final String diagnosis;
  final List<String> treatment;

  const _VetCase({
    required this.animal,
    required this.animalEmoji,
    required this.symptoms,
    required this.options,
    required this.correctIndex,
    required this.diagnosis,
    required this.treatment,
  });
}

class _VeterinaryGame extends StatefulWidget {
  const _VeterinaryGame();

  @override
  State<_VeterinaryGame> createState() => _VeterinaryGameState();
}

class _VeterinaryGameState extends State<_VeterinaryGame> {
  static const List<_VetCase> _cases = [
    _VetCase(
      animal: 'Perro, 3 años',
      animalEmoji: '🐕',
      symptoms: ['No come hace 2 días', 'Vomita frecuentemente', 'Abdomen hinchado', 'Muy decaído'],
      options: ['Darle más agua y esperar', 'Torsión gástrica — Cirugía de emergencia', 'Administrar vitaminas orales', 'Bañarlo y dejarlo descansar'],
      correctIndex: 1,
      diagnosis: 'Torsión gástrica (GDV)',
      treatment: ['Estabilizar con fluidoterapia IV', 'Radiografía abdominal urgente', 'Cirugía correctiva de emergencia', 'Monitoreo post-operatorio 48h'],
    ),
    _VetCase(
      animal: 'Gato, 7 años',
      animalEmoji: '🐈',
      symptoms: ['Bebe agua excesivamente', 'Orina muy frecuente', 'Pérdida de peso notoria', 'Pelo sin brillo'],
      options: ['Cambiar alimento y observar', 'Análisis de sangre — probable diabetes felina', 'Administrar antibióticos', 'Baño con champú vitamínico'],
      correctIndex: 1,
      diagnosis: 'Diabetes mellitus felina',
      treatment: ['Análisis de glucosa en sangre', 'Dieta baja en carbohidratos', 'Insulina subcutánea si confirma', 'Control glucémico semanal'],
    ),
    _VetCase(
      animal: 'Conejo, 1 año',
      animalEmoji: '🐇',
      symptoms: ['Sin heces hace 24h', 'No come heno', 'Posición encorvada', 'Rechina los dientes'],
      options: ['Es normal, no hacer nada', 'Estasis gastrointestinal — Tratamiento urgente', 'Darle más pellets', 'Ponerlo en una jaula pequeña'],
      correctIndex: 1,
      diagnosis: 'Estasis gastrointestinal',
      treatment: ['Masajes abdominales suaves', 'Estimular movimiento físico', 'Fluidoterapia si es grave', 'Revisar aporte de fibra (heno)'],
    ),
  ];

  int _caseIndex = 0;
  int? _selectedOption;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _VetCase get _current => _cases[_caseIndex];

  void _selectOption(int index) {
    if (_answered) return;
    setState(() {
      _selectedOption = index;
      _answered = true;
      if (index == _current.correctIndex) _score++;
    });
  }

  void _nextCase() {
    if (_caseIndex < _cases.length - 1) {
      setState(() {
        _caseIndex++;
        _selectedOption = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() {
    setState(() {
      _caseIndex = 0;
      _selectedOption = null;
      _answered = false;
      _score = 0;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _cases.length,
        emoji: _score == 3 ? '🏆' : _score >= 2 ? '🐾' : '📚',
        message: _score == 3
            ? '¡Excelente diagnóstico! Los animales están en buenas manos.'
            : _score >= 2
                ? 'Buen criterio clínico veterinario. Sigue practicando.'
                : 'Repasa las patologías más comunes. ¡Tú puedes!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_caseIndex + (_answered ? 1 : 0)) / _cases.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor: AlwaysStoppedAnimation<Color>(AppColors.teal),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Caso ${_caseIndex + 1} de ${_cases.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Animal card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.teal.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border:
                        Border.all(color: AppColors.teal.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(_current.animalEmoji,
                              style: const TextStyle(fontSize: 32)),
                          const SizedBox(width: 12),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Paciente: ${_current.animal}',
                                  style: theme.textTheme.titleMedium
                                      ?.copyWith(
                                          fontWeight: FontWeight.bold)),
                              Text('Consulta de urgencia',
                                  style: theme.textTheme.bodySmall
                                      ?.copyWith(color: theme.hintColor)),
                            ],
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text('Síntomas observados:',
                          style: theme.textTheme.labelMedium
                              ?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      ..._current.symptoms.map((s) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(
                              children: [
                                Icon(Icons.circle,
                                    size: 6, color: AppColors.teal),
                                const SizedBox(width: 8),
                                Text(s, style: theme.textTheme.bodyMedium),
                              ],
                            ),
                          )),
                    ],
                  ),
                ),

                const SizedBox(height: 20),
                Text('¿Cuál es tu diagnóstico y acción?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),

                // Options
                ..._current.options.asMap().entries.map((entry) {
                  final i = entry.key;
                  final opt = entry.value;
                  Color? color;
                  IconData? icon;

                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.check_circle_rounded;
                    } else if (i == _selectedOption) {
                      color = AppColors.orange;
                      icon = Icons.cancel_rounded;
                    }
                  }

                  return GestureDetector(
                    onTap: () => _selectOption(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: color ?? theme.dividerColor,
                          width: color != null ? 2 : 1,
                        ),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(
                        children: [
                          if (icon != null)
                            Icon(icon, color: color, size: 20)
                          else
                            CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.dividerColor,
                              child: Text('${i + 1}',
                                  style: theme.textTheme.labelSmall),
                            ),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Text(opt,
                                  style: theme.textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  );
                }),

                // Treatment plan after answer
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: AppColors.teal.withOpacity(0.08),
                      border: Border.all(
                          color: AppColors.teal.withOpacity(0.3)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            const Text('🩺',
                                style: TextStyle(fontSize: 18)),
                            const SizedBox(width: 8),
                            Text(
                                'Diagnóstico: ${_current.diagnosis}',
                                style: theme.textTheme.bodyMedium?.copyWith(
                                    fontWeight: FontWeight.bold)),
                          ],
                        ),
                        const SizedBox(height: 10),
                        Text('Plan de tratamiento:',
                            style: theme.textTheme.labelMedium
                                ?.copyWith(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 6),
                        ..._current.treatment.asMap().entries.map((e) =>
                            Padding(
                              padding: const EdgeInsets.only(bottom: 4),
                              child: Row(
                                children: [
                                  CircleAvatar(
                                      radius: 9,
                                      backgroundColor:
                                          AppColors.teal.withOpacity(0.2),
                                      child: Text('${e.key + 1}',
                                          style: TextStyle(
                                              fontSize: 9,
                                              color: AppColors.teal))),
                                  const SizedBox(width: 8),
                                  Expanded(
                                      child: Text(e.value,
                                          style: theme.textTheme.bodySmall)),
                                ],
                              ),
                            )),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _nextCase,
                      icon: Icon(_caseIndex < _cases.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_caseIndex < _cases.length - 1
                          ? 'Siguiente paciente'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🏗️ INGENIERÍA CIVIL
// Calcula cargas y elige materiales para una obra
// ─────────────────────────────────────────────

class _CivilChallenge {
  final String title;
  final String scenario;
  final String emoji;
  final List<String> options;
  final int correctIndex;
  final String norm;
  final String explanation;

  const _CivilChallenge({
    required this.title,
    required this.scenario,
    required this.emoji,
    required this.options,
    required this.correctIndex,
    required this.norm,
    required this.explanation,
  });
}

class _CivilEngineeringGame extends StatefulWidget {
  const _CivilEngineeringGame();

  @override
  State<_CivilEngineeringGame> createState() => _CivilEngineeringGameState();
}

class _CivilEngineeringGameState extends State<_CivilEngineeringGame> {
  static const List<_CivilChallenge> _challenges = [
    _CivilChallenge(
      title: 'Selección de Cimentación',
      scenario:
          'Vas a construir un edificio de 8 pisos en un suelo arcilloso con alta humedad. ¿Qué tipo de cimentación eliges?',
      emoji: '🏗️',
      options: [
        'Zapata aislada superficial',
        'Losa de cimentación corrida',
        'Pilotes de concreto reforzado hasta roca firme',
        'Mampostería de piedra sin refuerzo',
      ],
      correctIndex: 2,
      norm: 'ACI 318 — Diseño de Concreto Estructural',
      explanation:
          'En suelos arcillosos húmedos, los pilotes transfieren la carga hasta estratos resistentes profundos, evitando asentamientos diferenciales que podrían colapsar la estructura.',
    ),
    _CivilChallenge(
      title: 'Control de Calidad del Concreto',
      scenario:
          'Al recibir el concreto premezclado en obra, ¿cuál es la prueba inmediata obligatoria para verificar su trabajabilidad?',
      emoji: '🧱',
      options: [
        'Prueba de compresión a 28 días',
        'Prueba de revenimiento (Slump Test)',
        'Análisis químico en laboratorio',
        'Pesar el camión mixer',
      ],
      correctIndex: 1,
      norm: 'ASTM C143 — Slump Test',
      explanation:
          'El Slump Test mide la consistencia del concreto fresco en segundos. Valores fuera del rango especificado indican agua en exceso o defecto, comprometiendo la resistencia final.',
    ),
    _CivilChallenge(
      title: 'Análisis de Fallas',
      scenario:
          'Detectas grietas diagonales en las esquinas de ventanas de un edificio existente. ¿Cuál es la causa más probable?',
      emoji: '🔍',
      options: [
        'El concreto es de buena calidad, son grietas estéticas',
        'Asentamiento diferencial de la cimentación',
        'Exceso de pintura en la fachada',
        'Variación de temperatura ambiental normal',
      ],
      correctIndex: 1,
      norm: 'Patología estructural — Diagnóstico de grietas',
      explanation:
          'Las grietas en 45° en esquinas de vanos son el patrón clásico de asentamiento diferencial. Indican que distintas zonas de la cimentación se hundieron a velocidades distintas, generando tensiones.',
    ),
    _CivilChallenge(
      title: 'Seguridad en Obra',
      scenario:
          'Un trabajador va a realizar excavaciones mayores a 1.5 m de profundidad. ¿Qué medida es obligatoria según norma?',
      emoji: '⛑️',
      options: [
        'Solo chaleco reflectivo y casco',
        'Entibado o talud de seguridad + señalización perimetral',
        'Simplemente trabajar rápido para reducir tiempo en zanja',
        'No es necesario ningún equipo especial',
      ],
      correctIndex: 1,
      norm: 'OSHA 1926.652 — Excavaciones y zanjas',
      explanation:
          'Las zanjas mayores a 1.5 m requieren entibado (apuntalamiento lateral) o talud a 45° para evitar derrumbes. Un colapso de tierra puede ser fatal en segundos.',
    ),
  ];

  int _index = 0;
  int? _selected;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _CivilChallenge get _current => _challenges[_index];

  void _select(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
      if (i == _current.correctIndex) _score++;
    });
  }

  void _next() {
    if (_index < _challenges.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() => setState(() {
        _index = 0;
        _selected = null;
        _answered = false;
        _score = 0;
        _finished = false;
      });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const accent = Color(0xFFE67E22);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _challenges.length,
        emoji: _score >= 3 ? '🏆' : _score >= 2 ? '🏗️' : '📐',
        message: _score >= 3
            ? '¡Excelente criterio de ingeniería! Construirías obras sólidas.'
            : _score >= 2
                ? 'Buen desempeño. Repasa las normas técnicas.'
                : 'Necesitas reforzar conceptos estructurales. ¡Sigue estudiando!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_index + (_answered ? 1 : 0)) / _challenges.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor: const AlwaysStoppedAnimation<Color>(accent),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Reto ${_index + 1} de ${_challenges.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Challenge card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: accent.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(_current.emoji,
                              style: const TextStyle(fontSize: 26)),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(_current.title,
                                style: theme.textTheme.titleMedium
                                    ?.copyWith(fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(_current.scenario,
                          style: theme.textTheme.bodyMedium),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('¿Cuál es la decisión correcta?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                ..._current.options.asMap().entries.map((e) {
                  final i = e.key;
                  Color? color;
                  IconData? icon;
                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.check_circle_rounded;
                    } else if (i == _selected) {
                      color = AppColors.orange;
                      icon = Icons.cancel_rounded;
                    }
                  }
                  return GestureDetector(
                    onTap: () => _select(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: color ?? theme.dividerColor,
                            width: color != null ? 2 : 1),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(
                        children: [
                          if (icon != null)
                            Icon(icon, color: color, size: 20)
                          else
                            CircleAvatar(
                                radius: 12,
                                backgroundColor: theme.dividerColor,
                                child: Text('${i + 1}',
                                    style: theme.textTheme.labelSmall)),
                          const SizedBox(width: 12),
                          Expanded(
                              child: Text(e.value,
                                  style: theme.textTheme.bodyMedium)),
                        ],
                      ),
                    ),
                  );
                }),
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: accent.withOpacity(0.07),
                      border: Border.all(color: accent.withOpacity(0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.engineering_rounded,
                              size: 16, color: accent),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(_current.norm,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ]),
                        const SizedBox(height: 8),
                        Text(_current.explanation,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _next,
                      icon: Icon(_index < _challenges.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_index < _challenges.length - 1
                          ? 'Siguiente reto'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🧠 PSICOLOGÍA
// Identifica el trastorno y elige la intervención
// ─────────────────────────────────────────────

class _PsychCase {
  final String title;
  final String patientProfile;
  final List<String> behaviors;
  final List<String> options;
  final int correctIndex;
  final String approach;
  final String explanation;

  const _PsychCase({
    required this.title,
    required this.patientProfile,
    required this.behaviors,
    required this.options,
    required this.correctIndex,
    required this.approach,
    required this.explanation,
  });
}

class _PsychologyGame extends StatefulWidget {
  const _PsychologyGame();

  @override
  State<_PsychologyGame> createState() => _PsychologyGameState();
}

class _PsychologyGameState extends State<_PsychologyGame> {
  static const List<_PsychCase> _cases = [
    _PsychCase(
      title: 'Evaluación Clínica',
      patientProfile: 'Mujer, 28 años, consulta voluntaria',
      behaviors: [
        'Tristeza persistente más de 2 semanas',
        'Pérdida de interés en actividades que antes disfrutaba',
        'Dificultad para concentrarse en el trabajo',
        'Insomnio frecuente y fatiga constante',
      ],
      options: [
        'Trastorno bipolar — iniciar estabilizadores del ánimo',
        'Episodio depresivo mayor — terapia cognitivo-conductual',
        'Ansiedad generalizada — técnicas de relajación únicamente',
        'Estrés laboral normal — solo cambiar de trabajo',
      ],
      correctIndex: 1,
      approach: 'Terapia Cognitivo-Conductual (TCC)',
      explanation:
          'Los síntomas descritos (anhedonia, insomnio, fatiga y baja concentración por más de 2 semanas) son criterios diagnósticos del episodio depresivo mayor según DSM-5. La TCC es el tratamiento de primera línea basado en evidencia.',
    ),
    _PsychCase(
      title: 'Intervención en Crisis',
      patientProfile: 'Adolescente, 16 años, traído por padres',
      behaviors: [
        'Lavado de manos más de 30 veces al día',
        'Verifica repetidamente que puertas estén cerradas',
        'Angustia intensa si no completa sus rituales',
        'Pensamientos intrusivos de contaminación',
      ],
      options: [
        'Esquizofrenia — antipsicóticos de inmediato',
        'TOC — Exposición con Prevención de Respuesta (EPR)',
        'Fobia social — evitar situaciones que le incomoden',
        'Comportamiento normal de la adolescencia',
      ],
      correctIndex: 1,
      approach: 'Exposición con Prevención de Respuesta (EPR)',
      explanation:
          'Los rituales compulsivos con pensamientos intrusivos y angustia son el núcleo del TOC. La EPR (exposición gradual al estímulo sin realizar el ritual) es el tratamiento psicológico más efectivo, respaldado por múltiples meta-análisis.',
    ),
    _PsychCase(
      title: 'Psicología Organizacional',
      patientProfile: 'Empleado, 35 años, referido por RRHH',
      behaviors: [
        'Agotamiento emocional crónico en el trabajo',
        'Cinismo y distancia emocional con clientes',
        'Sensación de baja eficacia profesional',
        'Lleva 18 meses en esta situación',
      ],
      options: [
        'Depresión clínica — hospitalización inmediata',
        'Síndrome de Burnout — intervención en bienestar laboral',
        'Problema motivacional — aumento de sueldo',
        'Introversión de la personalidad — no requiere atención',
      ],
      correctIndex: 1,
      approach: 'Modelo de Maslach — Intervención en Burnout',
      explanation:
          'La tríada agotamiento-despersonalización-baja eficacia durante meses es el Burnout según Maslach. Requiere intervención en carga laboral, recursos de afrontamiento y, si hay comorbilidad, derivación clínica.',
    ),
    _PsychCase(
      title: 'Psicología Infantil',
      patientProfile: 'Niño, 7 años, referido por la escuela',
      behaviors: [
        'No puede mantenerse sentado más de 5 minutos',
        'Interrumpe constantemente a compañeros y docentes',
        'Pierde útiles escolares con frecuencia',
        'Actúa sin pensar en consecuencias',
      ],
      options: [
        'Trastorno oposicionista — solo disciplina estricta',
        'TDAH — evaluación multimodal y plan de apoyo',
        'Hipoglucemia — cambiar su dieta',
        'Es un niño travieso normal, no intervenir',
      ],
      correctIndex: 1,
      approach: 'Evaluación multimodal del TDAH (DSM-5)',
      explanation:
          'La inatención, hiperactividad e impulsividad en múltiples contextos (casa y escuela) desde temprana edad corresponden al TDAH. El abordaje incluye evaluación psicométrica, intervención conductual y coordinación con docentes.',
    ),
  ];

  int _index = 0;
  int? _selected;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _PsychCase get _current => _cases[_index];

  void _select(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
      if (i == _current.correctIndex) _score++;
    });
  }

  void _next() {
    if (_index < _cases.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() => setState(() {
        _index = 0;
        _selected = null;
        _answered = false;
        _score = 0;
        _finished = false;
      });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const accent = Color(0xFF17A589);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _cases.length,
        emoji: _score >= 3 ? '🏆' : _score >= 2 ? '🧠' : '📚',
        message: _score >= 3
            ? '¡Excelente criterio clínico! Tienes sensibilidad para la salud mental.'
            : _score >= 2
                ? 'Buen diagnóstico. Profundiza en el DSM-5.'
                : 'Sigue estudiando los trastornos psicológicos. ¡Tú puedes!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_index + (_answered ? 1 : 0)) / _cases.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor: const AlwaysStoppedAnimation<Color>(accent),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Caso ${_index + 1} de ${_cases.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: accent.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        const Text('🧠', style: TextStyle(fontSize: 24)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(_current.title,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                        ),
                      ]),
                      const SizedBox(height: 6),
                      Text('👤 ${_current.patientProfile}',
                          style: theme.textTheme.bodySmall
                              ?.copyWith(color: theme.hintColor)),
                      const SizedBox(height: 12),
                      Text('Conductas observadas:',
                          style: theme.textTheme.labelMedium
                              ?.copyWith(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 6),
                      ..._current.behaviors.map((b) => Padding(
                            padding: const EdgeInsets.only(bottom: 4),
                            child: Row(children: [
                              Icon(Icons.circle, size: 6, color: accent),
                              const SizedBox(width: 8),
                              Expanded(
                                  child: Text(b,
                                      style: theme.textTheme.bodyMedium)),
                            ]),
                          )),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('¿Cuál es el diagnóstico e intervención adecuada?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                ..._current.options.asMap().entries.map((e) {
                  final i = e.key;
                  Color? color;
                  IconData? icon;
                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.check_circle_rounded;
                    } else if (i == _selected) {
                      color = AppColors.orange;
                      icon = Icons.cancel_rounded;
                    }
                  }
                  return GestureDetector(
                    onTap: () => _select(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: color ?? theme.dividerColor,
                            width: color != null ? 2 : 1),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(children: [
                        if (icon != null)
                          Icon(icon, color: color, size: 20)
                        else
                          CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.dividerColor,
                              child: Text('${i + 1}',
                                  style: theme.textTheme.labelSmall)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(e.value,
                                style: theme.textTheme.bodyMedium)),
                      ]),
                    ),
                  );
                }),
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: accent.withOpacity(0.07),
                      border: Border.all(color: accent.withOpacity(0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.psychology_rounded,
                              size: 16, color: accent),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(_current.approach,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ]),
                        const SizedBox(height: 8),
                        Text(_current.explanation,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _next,
                      icon: Icon(_index < _cases.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_index < _cases.length - 1
                          ? 'Siguiente caso'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🎨 DISEÑO GRÁFICO
// Corrige piezas visuales con principios de diseño
// ─────────────────────────────────────────────

class _DesignChallenge {
  final String title;
  final String briefing;
  final String emoji;
  final String problem;
  final List<String> options;
  final int correctIndex;
  final String principle;
  final String explanation;

  const _DesignChallenge({
    required this.title,
    required this.briefing,
    required this.emoji,
    required this.problem,
    required this.options,
    required this.correctIndex,
    required this.principle,
    required this.explanation,
  });
}

class _GraphicDesignGame extends StatefulWidget {
  const _GraphicDesignGame();

  @override
  State<_GraphicDesignGame> createState() => _GraphicDesignGameState();
}

class _GraphicDesignGameState extends State<_GraphicDesignGame> {
  static const List<_DesignChallenge> _challenges = [
    _DesignChallenge(
      title: 'Identidad de Marca',
      briefing: 'Cliente: startup de tecnología juvenil. Paleta actual: gris oscuro + gris claro.',
      emoji: '🎨',
      problem: 'El cliente dice que su marca "se ve aburrida y no conecta con jóvenes". ¿Qué cambio de paleta aplicas?',
      options: [
        'Añadir más tonos de gris para mayor elegancia',
        'Introducir un color de acento vibrante (violeta o cyan) manteniendo el gris como base neutra',
        'Usar arcoíris de colores para atraer a todos',
        'Cambiar a blanco puro sin ningún acento',
      ],
      correctIndex: 1,
      principle: 'Principio de Jerarquía de Color — 60/30/10',
      explanation:
          'La regla 60-30-10: 60% color dominante (gris neutro), 30% secundario (blanco/negro) y 10% acento vibrante. Un solo acento potente crea energía sin perder profesionalismo.',
    ),
    _DesignChallenge(
      title: 'Tipografía',
      briefing: 'Afiche de evento cultural: usa 5 tipografías distintas actualmente.',
      emoji: '✏️',
      problem: '¿Cuál es el máximo de familias tipográficas recomendadas en una pieza de comunicación?',
      options: [
        '5 o más — cuantas más, más interesante',
        '2 familias tipográficas: una para títulos y otra para cuerpo',
        'Solo una tipografía para todo',
        'No importa, lo decide el cliente',
      ],
      correctIndex: 1,
      principle: 'Regla de las 2 tipografías — Contraste y armonía',
      explanation:
          'Más de 2 familias tipográficas crea caos visual. La combinación ideal: una display expresiva para titular (serif o display) y una sans-serif legible para el cuerpo. Contraste sin conflicto.',
    ),
    _DesignChallenge(
      title: 'Diseño UX/UI',
      briefing: 'App de delivery. El botón de "Confirmar pedido" es gris claro sobre fondo blanco.',
      emoji: '📱',
      problem: 'Usuarios reportan que no encuentran cómo finalizar su compra. ¿Cuál es el problema y solución?',
      options: [
        'El problema es el texto — cambiar la fuente',
        'Bajo contraste — el botón debe tener color de alta visibilidad y contraste AAA (WCAG)',
        'Agregar más botones para que sea más fácil encontrarlo',
        'El problema es el ícono del carrito',
      ],
      correctIndex: 1,
      principle: 'WCAG 2.1 — Contraste mínimo de accesibilidad',
      explanation:
          'Un ratio de contraste mínimo de 4.5:1 (AA) es obligatorio para texto. El gris sobre blanco falla esta prueba. El botón de acción principal debe ser el elemento más prominente de la pantalla.',
    ),
    _DesignChallenge(
      title: 'Composición Visual',
      briefing: 'Banner publicitario con foto de producto, texto y logo todos centrados.',
      emoji: '🖼️',
      problem: '¿Qué técnica de composición mejoraría el dinamismo y guiaría mejor la mirada?',
      options: [
        'Centrar todo aún más para mayor simetría',
        'Aplicar la Regla de Tercios para distribuir elementos en puntos de interés',
        'Reducir el tamaño de todos los elementos',
        'Usar solo texto sin imagen',
      ],
      correctIndex: 1,
      principle: 'Regla de Tercios — Composición dinámica',
      explanation:
          'La composición centrada es estática. Dividiendo el espacio en una cuadrícula de 3x3 y ubicando elementos clave en las intersecciones, se crea tensión visual que guía la mirada de forma natural y dinámica.',
    ),
  ];

  int _index = 0;
  int? _selected;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _DesignChallenge get _current => _challenges[_index];

  void _select(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
      if (i == _current.correctIndex) _score++;
    });
  }

  void _next() {
    if (_index < _challenges.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() => setState(() {
        _index = 0;
        _selected = null;
        _answered = false;
        _score = 0;
        _finished = false;
      });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const accent = Color(0xFF1B3A6B);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _challenges.length,
        emoji: _score >= 3 ? '🏆' : _score >= 2 ? '🎨' : '✏️',
        message: _score >= 3
            ? '¡Ojo de diseñador! Dominas los principios visuales.'
            : _score >= 2
                ? 'Buen criterio estético. Practica más composición.'
                : 'Estudia los fundamentos del diseño. ¡El ojo se entrena!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_index + (_answered ? 1 : 0)) / _challenges.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor: const AlwaysStoppedAnimation<Color>(accent),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Reto ${_index + 1} de ${_challenges.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Briefing card
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        accent.withOpacity(0.10),
                        const Color(0xFF8B5CF6).withOpacity(0.06),
                      ],
                    ),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: accent.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(_current.emoji,
                            style: const TextStyle(fontSize: 24)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(_current.title,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                        ),
                      ]),
                      const SizedBox(height: 10),
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.assignment_outlined, size: 16),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text('Briefing: ${_current.briefing}',
                                  style: theme.textTheme.bodySmall),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(_current.problem,
                          style: theme.textTheme.bodyMedium
                              ?.copyWith(fontWeight: FontWeight.w500)),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('¿Cuál es la solución de diseño correcta?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                ..._current.options.asMap().entries.map((e) {
                  final i = e.key;
                  Color? color;
                  IconData? icon;
                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.check_circle_rounded;
                    } else if (i == _selected) {
                      color = AppColors.orange;
                      icon = Icons.cancel_rounded;
                    }
                  }
                  return GestureDetector(
                    onTap: () => _select(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: color ?? theme.dividerColor,
                            width: color != null ? 2 : 1),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(children: [
                        if (icon != null)
                          Icon(icon, color: color, size: 20)
                        else
                          CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.dividerColor,
                              child: Text('${i + 1}',
                                  style: theme.textTheme.labelSmall)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(e.value,
                                style: theme.textTheme.bodyMedium)),
                      ]),
                    ),
                  );
                }),
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: accent.withOpacity(0.07),
                      border: Border.all(color: accent.withOpacity(0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.palette_rounded, size: 16, color: accent),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(_current.principle,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ]),
                        const SizedBox(height: 8),
                        Text(_current.explanation,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _next,
                      icon: Icon(_index < _challenges.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_index < _challenges.length - 1
                          ? 'Siguiente reto'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 💼 ADMINISTRACIÓN DE EMPRESAS
// Simula decisiones gerenciales en una empresa
// ─────────────────────────────────────────────

class _BusinessScenario {
  final String title;
  final String context;
  final String emoji;
  final String kpi; // Key metric shown
  final List<String> options;
  final int correctIndex;
  final String framework;
  final String explanation;

  const _BusinessScenario({
    required this.title,
    required this.context,
    required this.emoji,
    required this.kpi,
    required this.options,
    required this.correctIndex,
    required this.framework,
    required this.explanation,
  });
}

class _BusinessAdminGame extends StatefulWidget {
  const _BusinessAdminGame();

  @override
  State<_BusinessAdminGame> createState() => _BusinessAdminGameState();
}

class _BusinessAdminGameState extends State<_BusinessAdminGame> {
  static const List<_BusinessScenario> _scenarios = [
    _BusinessScenario(
      title: 'Gestión de Crisis',
      context:
          'Tu empresa de ropa tiene inventario acumulado por 3 meses. Las ventas cayeron 40% este trimestre.',
      emoji: '📦',
      kpi: '📉 Ventas: -40% | 🏭 Inventario: +300%',
      options: [
        'Ignorar el problema y esperar recuperación natural',
        'Análisis FODA + liquidación con descuento + ajuste de producción',
        'Contratar más vendedores sin cambiar estrategia',
        'Cerrar la empresa inmediatamente',
      ],
      correctIndex: 1,
      framework: 'Análisis FODA + Gestión de Inventario Lean',
      explanation:
          'El sobre-inventario con caída de ventas requiere acción inmediata: diagnosticar la causa (FODA), liberar capital con liquidación estratégica y ajustar producción. Ignorarlo profundiza la crisis de liquidez.',
    ),
    _BusinessScenario(
      title: 'Liderazgo de Equipos',
      context:
          'Tu equipo de 10 personas tiene alta rotación (4 renuncias en 6 meses) y baja productividad.',
      emoji: '👥',
      kpi: '🔄 Rotación: 40% | ⚡ Productividad: -25%',
      options: [
        'Aumentar la supervisión y control horario estricto',
        'Diagnóstico de clima laboral + plan de retención y motivación',
        'Reemplazar todo el equipo por personal nuevo',
        'Reducir salarios para aumentar la presión',
      ],
      correctIndex: 1,
      framework: 'Teoría de Motivación de Herzberg — Clima Organizacional',
      explanation:
          'Alta rotación indica problemas en factores motivacionales o higiénicos. Sin diagnóstico, cualquier solución es a ciegas. Encuesta de clima, entrevistas de salida y plan de retención basado en datos son el primer paso.',
    ),
    _BusinessScenario(
      title: 'Expansión de Mercado',
      context:
          'Tienes una cafetería exitosa en una ciudad. Un inversor te ofrece abrir 5 sucursales simultáneas en otras ciudades.',
      emoji: '☕',
      kpi: '✅ Sucursal actual: rentable | 💰 Capital disponible: limitado',
      options: [
        'Aceptar y abrir las 5 sucursales de inmediato',
        'Rechazar completamente la propuesta',
        'Negociar: abrir 1 sucursal piloto, evaluar resultados y escalar gradualmente',
        'Vender la cafetería original primero',
      ],
      correctIndex: 2,
      framework: 'Estrategia de Crecimiento Gradual — Modelo Lean Startup',
      explanation:
          'Expandir sin modelo probado en nuevos mercados es riesgoso. El piloto permite validar la operación, detectar problemas de escalabilidad y aprender antes de comprometer todo el capital. Crecer rápido sin base sólida destruye valor.',
    ),
    _BusinessScenario(
      title: 'Planeación Estratégica',
      context:
          'Empresa familiar con 20 años. El fundador se jubila y no hay plan de sucesión definido.',
      emoji: '🏢',
      kpi: '⚠️ Sin plan de sucesión | 👴 Fundador: 65 años',
      options: [
        'El hijo mayor toma el cargo automáticamente sin preparación',
        'Contratar a alguien externo sin consultar a la familia',
        'Diseñar plan de sucesión: perfiles, capacitación, transición gradual y gobierno corporativo',
        'No hacer nada, el fundador continúa indefinidamente',
      ],
      correctIndex: 2,
      framework: 'Gobierno Corporativo — Plan de Sucesión Estructurado',
      explanation:
          'El 70% de empresas familiares no sobrevive al cambio generacional sin planificación. Un plan de sucesión define perfiles requeridos, capacita al sucesor, establece roles y protege la continuidad del negocio.',
    ),
  ];

  int _index = 0;
  int? _selected;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _BusinessScenario get _current => _scenarios[_index];

  void _select(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
      if (i == _current.correctIndex) _score++;
    });
  }

  void _next() {
    if (_index < _scenarios.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() => setState(() {
        _index = 0;
        _selected = null;
        _answered = false;
        _score = 0;
        _finished = false;
      });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const accent = Color(0xFF17A589);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _scenarios.length,
        emoji: _score >= 3 ? '🏆' : _score >= 2 ? '💼' : '📚',
        message: _score >= 3
            ? '¡Excelente criterio gerencial! Sabrías liderar una empresa.'
            : _score >= 2
                ? 'Buen instinto de negocio. Profundiza en estrategia.'
                : 'Estudia más administración estratégica. ¡El liderazgo se aprende!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_index + (_answered ? 1 : 0)) / _scenarios.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor: const AlwaysStoppedAnimation<Color>(accent),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Escenario ${_index + 1} de ${_scenarios.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: accent.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(_current.emoji,
                            style: const TextStyle(fontSize: 26)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(_current.title,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                        ),
                      ]),
                      const SizedBox(height: 10),
                      Text(_current.context,
                          style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 8),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surfaceVariant,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(_current.kpi,
                            style: theme.textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600)),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('¿Cuál es la decisión gerencial correcta?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                ..._current.options.asMap().entries.map((e) {
                  final i = e.key;
                  Color? color;
                  IconData? icon;
                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.check_circle_rounded;
                    } else if (i == _selected) {
                      color = AppColors.orange;
                      icon = Icons.cancel_rounded;
                    }
                  }
                  return GestureDetector(
                    onTap: () => _select(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: color ?? theme.dividerColor,
                            width: color != null ? 2 : 1),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(children: [
                        if (icon != null)
                          Icon(icon, color: color, size: 20)
                        else
                          CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.dividerColor,
                              child: Text('${i + 1}',
                                  style: theme.textTheme.labelSmall)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(e.value,
                                style: theme.textTheme.bodyMedium)),
                      ]),
                    ),
                  );
                }),
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: accent.withOpacity(0.07),
                      border: Border.all(color: accent.withOpacity(0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.business_rounded,
                              size: 16, color: accent),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(_current.framework,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ]),
                        const SizedBox(height: 8),
                        Text(_current.explanation,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _next,
                      icon: Icon(_index < _scenarios.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_index < _scenarios.length - 1
                          ? 'Siguiente escenario'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🧾 CONTADURÍA
// Resuelve asientos contables y toma decisiones fiscales
// ─────────────────────────────────────────────

class _AccountingProblem {
  final String title;
  final String scenario;
  final String emoji;
  final String transaction;
  final List<String> options;
  final int correctIndex;
  final String standard;
  final String explanation;

  const _AccountingProblem({
    required this.title,
    required this.scenario,
    required this.emoji,
    required this.transaction,
    required this.options,
    required this.correctIndex,
    required this.standard,
    required this.explanation,
  });
}

class _AccountingGame extends StatefulWidget {
  const _AccountingGame();

  @override
  State<_AccountingGame> createState() => _AccountingGameState();
}

class _AccountingGameState extends State<_AccountingGame> {
  static const List<_AccountingProblem> _problems = [
    _AccountingProblem(
      title: 'Principio de Partida Doble',
      scenario: 'Una empresa compra equipo de cómputo por L.50,000 pagando al contado.',
      emoji: '💻',
      transaction: 'Transacción: Compra de equipo — L.50,000 efectivo',
      options: [
        'Débito: Gastos / Crédito: Caja — L.50,000',
        'Débito: Equipo de Cómputo / Crédito: Caja — L.50,000',
        'Débito: Caja / Crédito: Equipo — L.50,000',
        'Solo se registra en el libro de egresos',
      ],
      correctIndex: 1,
      standard: 'NIC 16 — Propiedades, Planta y Equipo',
      explanation:
          'Al comprar un activo fijo al contado: se DEBITA la cuenta de activo (equipo) porque aumenta, y se ACREDITA Caja porque disminuye. Todo activo pagado en efectivo sigue este patrón.',
    ),
    _AccountingProblem(
      title: 'Depreciación de Activos',
      scenario: 'Un vehículo cuesta L.200,000 con vida útil de 5 años y valor residual de L.20,000.',
      emoji: '🚗',
      transaction: 'Método: Línea Recta | Vida útil: 5 años | Valor residual: L.20,000',
      options: [
        'Depreciar L.40,000 anuales sin considerar valor residual',
        'Depreciar L.36,000 anuales: (200,000 - 20,000) / 5',
        'Depreciar todo el primer año como gasto',
        'No depreciar si el vehículo aún funciona bien',
      ],
      correctIndex: 1,
      standard: 'NIC 16 — Método de Línea Recta',
      explanation:
          'Fórmula: (Costo - Valor Residual) / Vida Útil = (200,000 - 20,000) / 5 = L.36,000 anuales. El valor residual es lo que se espera recuperar al final, por eso se resta antes de calcular.',
    ),
    _AccountingProblem(
      title: 'Estados Financieros',
      scenario: 'El gerente necesita saber si la empresa puede pagar sus deudas a corto plazo.',
      emoji: '📊',
      transaction: 'Activo Corriente: L.500,000 | Pasivo Corriente: L.300,000',
      options: [
        'Revisar el Estado de Resultados del año pasado',
        'Calcular la Razón Corriente: 500,000 / 300,000 = 1.67 — empresa solvente',
        'Preguntar a los empleados si hay dinero en caja',
        'Revisar el estado de cambios en el patrimonio',
      ],
      correctIndex: 1,
      standard: 'Análisis de Liquidez — Razón Corriente',
      explanation:
          'Razón Corriente = Activo Corriente / Pasivo Corriente. Un valor > 1 indica que la empresa puede cubrir sus obligaciones a corto plazo. 1.67 significa que por cada L.1 de deuda, hay L.1.67 de activos disponibles.',
    ),
    _AccountingProblem(
      title: 'Obligaciones Fiscales',
      scenario: 'Una empresa natural registró ingresos anuales de L.800,000 con gastos deducibles de L.500,000.',
      emoji: '🧾',
      transaction: 'Renta neta gravable: L.300,000 | ISR Honduras: 25%',
      options: [
        'Pagar ISR sobre los L.800,000 brutos',
        'No pagar ISR porque tuvo gastos',
        'Calcular ISR sobre la renta neta: L.300,000 × 25% = L.75,000',
        'El ISR solo lo pagan las empresas grandes',
      ],
      correctIndex: 2,
      standard: 'Ley del Impuesto sobre la Renta — Honduras',
      explanation:
          'El ISR se calcula sobre la renta neta (ingresos - gastos deducibles permitidos por ley). L.800,000 - L.500,000 = L.300,000 × 25% = L.75,000 de impuesto. Gravar los ingresos brutos sería incorrecto y causa pago excesivo.',
    ),
  ];

  int _index = 0;
  int? _selected;
  bool _answered = false;
  int _score = 0;
  bool _finished = false;

  _AccountingProblem get _current => _problems[_index];

  void _select(int i) {
    if (_answered) return;
    setState(() {
      _selected = i;
      _answered = true;
      if (i == _current.correctIndex) _score++;
    });
  }

  void _next() {
    if (_index < _problems.length - 1) {
      setState(() {
        _index++;
        _selected = null;
        _answered = false;
      });
    } else {
      setState(() => _finished = true);
    }
  }

  void _reset() => setState(() {
        _index = 0;
        _selected = null;
        _answered = false;
        _score = 0;
        _finished = false;
      });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const accent = Color(0xFFE67E22);

    if (_finished) {
      return _ResultScreen(
        score: _score,
        total: _problems.length,
        emoji: _score >= 3 ? '🏆' : _score >= 2 ? '🧾' : '📚',
        message: _score >= 3
            ? '¡Excelente! Dominas los principios contables. Los números no te mienten.'
            : _score >= 2
                ? 'Buen manejo contable. Practica más con casos reales.'
                : 'Repasa los principios de contabilidad. ¡La práctica hace al contador!',
        onReset: _reset,
      );
    }

    return Column(
      children: [
        LinearProgressIndicator(
          value: (_index + (_answered ? 1 : 0)) / _problems.length,
          minHeight: 6,
          backgroundColor: theme.dividerColor,
          valueColor: const AlwaysStoppedAnimation<Color>(accent),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Problema ${_index + 1} de ${_problems.length}',
                  style: theme.textTheme.bodySmall),
              Text('⭐ $_score pts', style: theme.textTheme.bodySmall),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: accent.withOpacity(0.08),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: accent.withOpacity(0.3)),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(children: [
                        Text(_current.emoji,
                            style: const TextStyle(fontSize: 26)),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(_current.title,
                              style: theme.textTheme.titleMedium
                                  ?.copyWith(fontWeight: FontWeight.bold)),
                        ),
                      ]),
                      const SizedBox(height: 10),
                      Text(_current.scenario,
                          style: theme.textTheme.bodyMedium),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: accent.withOpacity(0.12),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(
                              color: accent.withOpacity(0.3), width: 1),
                        ),
                        child: Row(children: [
                          Icon(Icons.calculate_rounded,
                              size: 16, color: accent),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(_current.transaction,
                                style: theme.textTheme.bodySmall?.copyWith(
                                    fontWeight: FontWeight.w600)),
                          ),
                        ]),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text('¿Cuál es el registro o decisión contable correcta?',
                    style: theme.textTheme.titleSmall
                        ?.copyWith(fontWeight: FontWeight.w600)),
                const SizedBox(height: 10),
                ..._current.options.asMap().entries.map((e) {
                  final i = e.key;
                  Color? color;
                  IconData? icon;
                  if (_answered) {
                    if (i == _current.correctIndex) {
                      color = AppColors.success;
                      icon = Icons.check_circle_rounded;
                    } else if (i == _selected) {
                      color = AppColors.orange;
                      icon = Icons.cancel_rounded;
                    }
                  }
                  return GestureDetector(
                    onTap: () => _select(i),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(14),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                            color: color ?? theme.dividerColor,
                            width: color != null ? 2 : 1),
                        color: color?.withOpacity(0.1) ?? theme.cardColor,
                      ),
                      child: Row(children: [
                        if (icon != null)
                          Icon(icon, color: color, size: 20)
                        else
                          CircleAvatar(
                              radius: 12,
                              backgroundColor: theme.dividerColor,
                              child: Text('${i + 1}',
                                  style: theme.textTheme.labelSmall)),
                        const SizedBox(width: 12),
                        Expanded(
                            child: Text(e.value,
                                style: theme.textTheme.bodyMedium)),
                      ]),
                    ),
                  );
                }),
                if (_answered) ...[
                  const SizedBox(height: 12),
                  Container(
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(12),
                      color: accent.withOpacity(0.07),
                      border: Border.all(color: accent.withOpacity(0.25)),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(children: [
                          Icon(Icons.menu_book_rounded,
                              size: 16, color: accent),
                          const SizedBox(width: 6),
                          Expanded(
                            child: Text(_current.standard,
                                style: theme.textTheme.labelSmall?.copyWith(
                                    color: accent,
                                    fontWeight: FontWeight.w600)),
                          ),
                        ]),
                        const SizedBox(height: 8),
                        Text(_current.explanation,
                            style: theme.textTheme.bodySmall),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton.icon(
                      onPressed: _next,
                      icon: Icon(_index < _problems.length - 1
                          ? Icons.arrow_forward_rounded
                          : Icons.emoji_events_rounded),
                      label: Text(_index < _problems.length - 1
                          ? 'Siguiente problema'
                          : 'Ver resultados'),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

// ─────────────────────────────────────────────
// 🏆 PANTALLA DE RESULTADOS — Compartida
// ─────────────────────────────────────────────

class _ResultScreen extends StatelessWidget {
  final int score;
  final int total;
  final String emoji;
  final String message;
  final VoidCallback onReset;

  const _ResultScreen({
    required this.score,
    required this.total,
    required this.emoji,
    required this.message,
    required this.onReset,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final percent = (score / total * 100).round();

    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(emoji, style: const TextStyle(fontSize: 64)),
            const SizedBox(height: 16),
            Text('$score / $total correctos',
                style: theme.textTheme.headlineMedium
                    ?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('$percent% de aciertos',
                style: theme.textTheme.titleMedium
                    ?.copyWith(color: theme.hintColor)),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(16),
                color: theme.colorScheme.surfaceVariant,
              ),
              child: Text(
                message,
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge
                    ?.copyWith(fontWeight: FontWeight.w500),
              ),
            ),
            const SizedBox(height: 28),
            ElevatedButton.icon(
              onPressed: onReset,
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Jugar de nuevo'),
            ),
          ],
        ),
      ),
    );
  }
}