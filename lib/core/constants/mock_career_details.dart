import '../../domain/entities/career_fact.dart';
import '../../domain/entities/quiz_question.dart';

const Map<String, CareerFact> mockCareerFacts = {
  '1': CareerFact(
    funFacts: [
      'Los ingenieros en sistemas participan en el desarrollo de apps, videojuegos, ciberseguridad e inteligencia artificial.',
      'Muchas soluciones tecnológicas que usas a diario fueron diseñadas por equipos multidisciplinarios de desarrollo.',
      'Es una carrera con alta demanda en América Latina y el mundo.',
    ],
    averageSalary: 'L. 18,000 - L. 45,000',
    stats: [
      'Alta demanda laboral',
      'Posibilidad de trabajo remoto',
      'Gran crecimiento en IA y datos',
    ],
  ),
  '2': CareerFact(
    funFacts: [
      'La medicina combina ciencia, empatía y toma de decisiones rápidas.',
      'Existen muchas especialidades: pediatría, cirugía, cardiología y más.',
      'La formación continua es parte esencial de esta profesión.',
    ],
    averageSalary: 'L. 25,000 - L. 60,000+',
    stats: [
      'Alta responsabilidad social',
      'Formación extensa',
      'Gran impacto humano',
    ],
  ),
  '3': CareerFact(
    funFacts: [
      'Los profesionales del derecho pueden trabajar en litigio, empresa, academia, sector público o tecnología legal.',
      'El derecho digital y la protección de datos son áreas en crecimiento.',
      'No todo abogado va a juicio; muchos asesoran, negocian o redactan contratos.',
    ],
    averageSalary: 'L. 15,000 - L. 40,000',
    stats: [
      'Amplias áreas de especialización',
      'Alta capacidad analítica',
      'Buena comunicación requerida',
    ],
  ),
};

const Map<String, List<QuizQuestion>> mockCareerQuestions = {
  '1': [
    QuizQuestion(
      question: '¿Disfrutas resolver problemas usando lógica y tecnología?',
      options: [
        QuizOption(text: 'Muchísimo', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa crear apps, videojuegos o sitios web?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Me llama la atención', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta aprender herramientas digitales nuevas?',
      options: [
        QuizOption(text: 'Sí, rápido me adapto', points: 10),
        QuizOption(text: 'Depende', points: 6),
        QuizOption(text: 'Me cuesta', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta pensar paso a paso para encontrar soluciones?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Más o menos', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa entender cómo funcionan las computadoras y sistemas?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te emociona la idea de trabajar en innovación y tecnología?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'Un poco', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
  ],
  '2': [
    QuizQuestion(
      question: '¿Te interesa ayudar directamente a otras personas?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Sí, un poco', points: 6),
        QuizOption(text: 'No es lo principal', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Toleras bien situaciones de presión?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'Más o menos', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustan las ciencias biológicas?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa aprender sobre el cuerpo humano?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te consideras una persona cuidadosa y observadora?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría trabajar en hospitales, clínicas o brigadas de salud?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
  ],
  '3': [
    QuizQuestion(
      question: '¿Te gusta argumentar y defender tus ideas?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa la justicia, las normas y los derechos?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te sientes cómodo leyendo y analizando textos?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'Más o menos', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría mediar o resolver conflictos?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa hablar en público o debatir?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría trabajar defendiendo personas o instituciones?',
      options: [
        QuizOption(text: 'Sí, claro', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
  ],
  '4': [
    QuizQuestion(
      question: '¿Te gusta diseñar espacios y estructuras?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesan los planos, edificios y ciudades?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta combinar creatividad con funcionalidad?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'Más o menos', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta observar cómo están construidos los edificios?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Disfrutas dibujar, imaginar o planificar espacios?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría participar en proyectos de construcción o urbanismo?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
  ],
  '19': [
    QuizQuestion(
      question: '¿Te gustan los animales y disfrutas cuidarlos?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Sí, algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría aprender sobre salud y bienestar animal?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te sientes cómodo trabajando con distintos tipos de animales?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'Depende', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría ayudar a mascotas enfermas o heridas?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'Sí, un poco', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesan temas de anatomía, salud y nutrición animal?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te ves trabajando en clínicas veterinarias o rescate animal?',
      options: [
        QuizOption(text: 'Sí, claro', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
  ],
};
const Map<String, List<String>> mockDragItems = {
  '1': [
    'Código',
    'Base de datos',
    'App móvil',
    'Ciberseguridad',
  ],
  '2': [
    'Estetoscopio',
    'Diagnóstico',
    'Paciente',
    'Anatomía',
  ],
  '3': [
    'Contrato',
    'Justicia',
    'Argumentación',
    'Ley',
  ],
};