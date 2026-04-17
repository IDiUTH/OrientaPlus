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
        return const _SystemsGame();
      case '2':
        return const _MedicineGame();
      case '3':
        return const _LawGame();
      case '4':
        return const _ArchitectureGame();
      case '19':
        return const _VeterinaryGame();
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

class _SystemsGame extends StatefulWidget {
  const _SystemsGame();

  @override
  State<_SystemsGame> createState() => _SystemsGameState();
}

class _SystemsGameState extends State<_SystemsGame> {
  final List<String> _correctOrder = [
    'Inicio',
    'Leer datos',
    'Procesar información',
    'Mostrar resultado',
  ];

  List<String> _currentOrder = [
    'Mostrar resultado',
    'Inicio',
    'Procesar información',
    'Leer datos',
  ];

  String _message = '';

  void _checkOrder() {
    final isCorrect = _currentOrder.join('|') == _correctOrder.join('|');

    setState(() {
      _message = isCorrect
          ? '¡Excelente! Ordenaste correctamente la lógica de un programa.'
          : 'Aún no está correcto. Intenta reorganizar los pasos.';
    });
  }

  void _resetGame() {
    setState(() {
      _currentOrder = [
        'Mostrar resultado',
        'Inicio',
        'Procesar información',
        'Leer datos',
      ];
      _message = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Ordena la secuencia de programación',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 10),
          Text(
            'Arrastra los pasos hasta colocarlos en el orden correcto.',
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 20),
          Expanded(
            child: ReorderableListView(
              children: _currentOrder
                  .map(
                    (step) => Card(
                      key: ValueKey(step),
                      child: ListTile(
                        leading: const Icon(Icons.drag_handle_rounded),
                        title: Text(step),
                      ),
                    ),
                  )
                  .toList(),
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex--;
                  final item = _currentOrder.removeAt(oldIndex);
                  _currentOrder.insert(newIndex, item);
                  _message = '';
                });
              },
            ),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: _checkOrder,
            child: const Text('Verificar orden'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: _resetGame,
            child: const Text('Reiniciar'),
          ),
          const SizedBox(height: 12),
          if (_message.isNotEmpty)
            Text(
              _message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: _message.startsWith('¡Excelente!')
                        ? AppColors.success
                        : AppColors.orange,
                    fontWeight: FontWeight.w600,
                  ),
            ),
        ],
      ),
    );
  }
}

class _MedicineGame extends StatefulWidget {
  const _MedicineGame();

  @override
  State<_MedicineGame> createState() => _MedicineGameState();
}

class _MedicineGameState extends State<_MedicineGame> {
  int _step = 0;
  String _message = 'Paciente con fiebre y dolor de cabeza. ¿Qué haces primero?';

  void _choose(String action) {
    setState(() {
      if (_step == 0 && action == 'Evaluar síntomas') {
        _step = 1;
        _message = 'Bien. Ahora elige el siguiente paso.';
      } else if (_step == 1 && action == 'Tomar signos vitales') {
        _step = 2;
        _message = 'Muy bien. Ahora decide qué sigue.';
      } else if (_step == 2 && action == 'Orientar tratamiento') {
        _step = 3;
        _message = '¡Excelente! Atendiste el caso en un orden lógico.';
      } else {
        _message = 'Ese paso no es el más adecuado en este momento. Intenta otra vez.';
      }
    });
  }

  void _reset() {
    setState(() {
      _step = 0;
      _message = 'Paciente con fiebre y dolor de cabeza. ¿Qué haces primero?';
    });
  }

  @override
  Widget build(BuildContext context) {
    final isFinished = _step == 3;

    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Atiende al paciente',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Text(
                _message,
                style: Theme.of(context).textTheme.bodyLarge,
                textAlign: TextAlign.center,
              ),
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: isFinished ? null : () => _choose('Evaluar síntomas'),
            child: const Text('Evaluar síntomas'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: isFinished ? null : () => _choose('Tomar signos vitales'),
            child: const Text('Tomar signos vitales'),
          ),
          const SizedBox(height: 12),
          ElevatedButton(
            onPressed: isFinished ? null : () => _choose('Orientar tratamiento'),
            child: const Text('Orientar tratamiento'),
          ),
          const SizedBox(height: 12),
          OutlinedButton(
            onPressed: _reset,
            child: const Text('Reiniciar caso'),
          ),
        ],
      ),
    );
  }
}

class _LawGame extends StatefulWidget {
  const _LawGame();

  @override
  State<_LawGame> createState() => _LawGameState();
}

class _LawGameState extends State<_LawGame> {
  String _result = '';
  int _score = 0;

  void _answer(bool correct) {
    setState(() {
      if (correct) {
        _score++;
        _result = 'Buena decisión legal. Vas por buen camino.';
      } else {
        _result = 'Esa no parece la mejor decisión. Piensa en derechos y debido proceso.';
      }
    });
  }

  void _reset() {
    setState(() {
      _result = '';
      _score = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Decisión legal',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Caso:',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                const Text(
                  'Una persona firma un contrato sin leerlo y luego descubre una cláusula abusiva. ¿Qué debería hacer primero?',
                ),
                const SizedBox(height: 16),
                ElevatedButton(
                  onPressed: () => _answer(true),
                  child: const Text('Buscar asesoría legal y revisar el contrato'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => _answer(false),
                  child: const Text('Ignorar el problema'),
                ),
                const SizedBox(height: 10),
                ElevatedButton(
                  onPressed: () => _answer(false),
                  child: const Text('Romper el contrato sin consultar'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        if (_result.isNotEmpty)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Text(
                _result,
                style: Theme.of(context).textTheme.bodyLarge,
              ),
            ),
          ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: _reset,
          child: const Text('Reiniciar decisión'),
        ),
      ],
    );
  }
}

class _VeterinaryGame extends StatefulWidget {
  const _VeterinaryGame();

  @override
  State<_VeterinaryGame> createState() => _VeterinaryGameState();
}

class _VeterinaryGameState extends State<_VeterinaryGame> {
  bool _cleaned = false;
  bool _fed = false;
  bool _checked = false;

  String get _message {
    if (_cleaned && _fed && _checked) {
      return '¡Excelente! La mascota fue atendida correctamente.';
    }
    return 'Completa los 3 cuidados para ayudar a la mascota.';
  }

  void _reset() {
    setState(() {
      _cleaned = false;
      _fed = false;
      _checked = false;
    });
  }

  Widget _buildActionCard({
    required String title,
    required bool completed,
    required VoidCallback onTap,
    required IconData icon,
  }) {
    return Card(
      child: ListTile(
        leading: Icon(
          completed ? Icons.check_circle_rounded : icon,
          color: completed ? AppColors.success : AppColors.teal,
        ),
        title: Text(title),
        trailing: completed
            ? const Text('Listo')
            : ElevatedButton(
                onPressed: onTap,
                child: const Text('Hacer'),
              ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(
          'Cuida a la mascota',
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Text(
              _message,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
          ),
        ),
        const SizedBox(height: 16),
        _buildActionCard(
          title: 'Limpiar al perro',
          completed: _cleaned,
          onTap: () {
            setState(() {
              _cleaned = true;
            });
          },
          icon: Icons.cleaning_services_rounded,
        ),
        _buildActionCard(
          title: 'Dar alimento',
          completed: _fed,
          onTap: () {
            setState(() {
              _fed = true;
            });
          },
          icon: Icons.restaurant_rounded,
        ),
        _buildActionCard(
          title: 'Revisar estado de salud',
          completed: _checked,
          onTap: () {
            setState(() {
              _checked = true;
            });
          },
          icon: Icons.medical_services_rounded,
        ),
        const SizedBox(height: 12),
        OutlinedButton(
          onPressed: _reset,
          child: const Text('Reiniciar cuidados'),
        ),
      ],
    );
  }
}

class _ArchitectureGame extends StatefulWidget {
  const _ArchitectureGame();

  @override
  State<_ArchitectureGame> createState() => _ArchitectureGameState();
}

class _ArchitectureGameState extends State<_ArchitectureGame> {
  final List<String> _correctOrder = [
    'Diseñar plano',
    'Preparar terreno',
    'Construir estructura',
    'Revisar acabado',
  ];

  List<String> _currentOrder = [
    'Construir estructura',
    'Revisar acabado',
    'Diseñar plano',
    'Preparar terreno',
  ];

  String _message = '';

  void _checkOrder() {
    final isCorrect = _currentOrder.join('|') == _correctOrder.join('|');

    setState(() {
      _message = isCorrect
          ? '¡Muy bien! Comprendes la secuencia básica de un proyecto arquitectónico.'
          : 'Todavía no está en el orden ideal. Intenta otra vez.';
    });
  }

  void _resetGame() {
    setState(() {
      _currentOrder = [
        'Construir estructura',
        'Revisar acabado',
        'Diseñar plano',
        'Preparar terreno',
      ];
      _message = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            'Organiza las etapas de construcción',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 14),
          Expanded(
            child: ReorderableListView(
              children: _currentOrder
                  .map(
                    (item) => Card(
                      key: ValueKey(item),
                      child: ListTile(
                        leading: const Icon(Icons.drag_handle_rounded),
                        title: Text(item),
                      ),
                    ),
                  )
                  .toList(),
              onReorder: (oldIndex, newIndex) {
                setState(() {
                  if (newIndex > oldIndex) newIndex--;
                  final item = _currentOrder.removeAt(oldIndex);
                  _currentOrder.insert(newIndex, item);
                  _message = '';
                });
              },
            ),
          ),
          ElevatedButton(
            onPressed: _checkOrder,
            child: const Text('Verificar orden'),
          ),
          const SizedBox(height: 10),
          OutlinedButton(
            onPressed: _resetGame,
            child: const Text('Reiniciar'),
          ),
          const SizedBox(height: 12),
          if (_message.isNotEmpty)
            Text(
              _message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: _message.startsWith('¡Muy bien!')
                        ? AppColors.success
                        : AppColors.orange,
                    fontWeight: FontWeight.w600,
                  ),
            ),
        ],
      ),
    );
  }
}