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
  '4': CareerFact(
    funFacts: [
      'Los arquitectos no solo diseñan edificios, sino también espacios urbanos, interiores y soluciones sostenibles.',
      'La realidad virtual y el BIM (modelado 3D) han revolucionado la forma en que los arquitectos diseñan.',
      'La arquitectura antigua sigue inspirando a profesionales modernos para crear espacios duraderos y hermosos.',
    ],
    averageSalary: 'L. 16,000 - L. 50,000',
    stats: [
      'Creatividad + funcionalidad',
      'Impacto visual en ciudades',
      'Colaboración interdisciplinaria',
    ],
  ),
  '5': CareerFact(
    funFacts: [
      'Los psicólogos trabajan no solo en clínicas, sino en empresas, escuelas, deportes e investigación.',
      'La psicología positiva se enfoca en mejorar el bienestar en lugar de solo tratar enfermedades mentales.',
      'El comportamiento humano sigue siendo uno de los grandes misterios de la ciencia.',
    ],
    averageSalary: 'L. 12,000 - L. 35,000',
    stats: [
      'Comprensión del comportamiento',
      'Múltiples especializaciones',
      'Impacto emocional positivo',
    ],
  ),
  '7': CareerFact(
    funFacts: [
      'El diseño gráfico combina arte, psicología y tecnología para comunicar mensajes visuales efectivos.',
      'Cada elemento de un diseño (color, tipografía, espacios) tiene un propósito psicológico específico.',
      'El diseño responsable puede influir positivamente en la sociedad y el medio ambiente.',
    ],
    averageSalary: 'L. 10,000 - L. 30,000',
    stats: [
      'Creatividad digital',
      'Demanda en marketing y branding',
      'Trabajo freelance disponible',
    ],
  ),
  '8': CareerFact(
    funFacts: [
      'Los administradores no solo dirigen empresas, sino también ONGs, hospitales, escuelas y gobiernos.',
      'La administración moderna se enfoca en sostenibilidad, innovación y bienestar de los colaboradores.',
      'Las habilidades de liderazgo y comunicación son tan importantes como los números y estrategias.',
    ],
    averageSalary: 'L. 14,000 - L. 45,000',
    stats: [
      'Liderazgo y gestión estratégica',
      'Amplio campo laboral',
      'Oportunidades internacionales',
    ],
  ),
  '9': CareerFact(
    funFacts: [
      'Los contadores no solo hacen cálculos, sino que asesoran empresas en decisiones financieras y fiscales.',
      'La contabilidad digital y los softwares especializados han transformado esta profesión.',
      'La ética profesional es fundamental en esta carrera, ya que manejan información confidencial.',
    ],
    averageSalary: 'L. 13,000 - L. 40,000',
    stats: [
      'Precisión y análisis',
      'Demanda constante en empresas',
      'Certificaciones internacionales disponibles',
    ],
  ),
  '12': CareerFact(
    funFacts: [
      'Los ingenieros civiles construyen las infraestructuras que usamos diariamente: puentes, carreteras, edificios y represas.',
      'La sustentabilidad y la resiliencia climática son cada vez más importantes en los nuevos proyectos.',
      'Esta carrera requiere precisión matemática, creatividad y responsabilidad social.',
    ],
    averageSalary: 'L. 17,000 - L. 55,000',
    stats: [
      'Impacto en infraestructura',
      'Estabilidad laboral',
      'Proyectos de gran escala',
    ],
  ),
  '19': CareerFact(
    funFacts: [
      'Los veterinarios no solo atienden mascotas, sino que trabajan en granjas, zoológicos, laboratorios y salud pública animal.',
      'La medicina veterinaria es crucial para la seguridad alimentaria y la prevención de zoonosis.',
      'El bienestar animal es cada vez más importante en la sociedad moderna.',
    ],
    averageSalary: 'L. 11,000 - L. 32,000',
    stats: [
      'Pasión por animales',
      'Trabajo en diversas áreas',
      'Responsabilidad de salud pública',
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
  '5': [
    QuizQuestion(
      question: '¿Te interesa entender por qué las personas actúan como lo hacen?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta escuchar y empatizar con otros?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa la salud mental y el bienestar emocional?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Disfrutas aprender sobre la mente humana?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te sientes cómodo trabajando con personas en situaciones difíciles?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'Depende', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría ayudar a otros a mejorar su calidad de vida?',
      options: [
        QuizOption(text: 'Sí, claro', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
  ],
  '7': [
    QuizQuestion(
      question: '¿Te apasiona crear cosas visualmente atractivas?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta trabajar con colores, formas y composiciones?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa la comunicación visual y el branding?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Disfrutas usando herramientas digitales de diseño?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te importa que tu trabajo tenga impacto visual?',
      options: [
        QuizOption(text: 'Sí, es importante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría trabajar en publicidad, diseño web o animación?',
      options: [
        QuizOption(text: 'Sí, claro', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
  ],
  '8': [
    QuizQuestion(
      question: '¿Te gusta organizar, planificar y delegar tareas?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa aprender sobre estrategia empresarial?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Disfrutas tomar decisiones basadas en datos y análisis?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta trabajar en equipo y motivar a otros?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa la finanzas y la economía empresarial?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te ves liderando una empresa o área estratégica?',
      options: [
        QuizOption(text: 'Sí, claro', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
  ],
  '9': [
    QuizQuestion(
      question: '¿Te gusta trabajar con números y datos?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa la fiscalidad, impuestos y regulaciones?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Eres detallista y te importa la precisión?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'A veces', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta analizar información financiera?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesa la ética profesional y la responsabilidad?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría asesorar a empresas en decisiones financieras?',
      options: [
        QuizOption(text: 'Sí, claro', points: 10),
        QuizOption(text: 'Tal vez', points: 6),
        QuizOption(text: 'No realmente', points: 2),
      ],
    ),
  ],
  '12': [
    QuizQuestion(
      question: '¿Te gusta diseñar y construir estructuras?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te interesan las infraestructuras y obras públicas?',
      options: [
        QuizOption(text: 'Sí, bastante', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gusta trabajar con planos y cálculos técnicos?',
      options: [
        QuizOption(text: 'Sí, totalmente', points: 10),
        QuizOption(text: 'Más o menos', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Disfrutas resolver problemas técnicos complejos?',
      options: [
        QuizOption(text: 'Sí, mucho', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'Poco', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te importa el impacto ambiental en los proyectos?',
      options: [
        QuizOption(text: 'Sí', points: 10),
        QuizOption(text: 'Algo', points: 6),
        QuizOption(text: 'No mucho', points: 2),
      ],
    ),
    QuizQuestion(
      question: '¿Te gustaría liderar proyectos de construcción a gran escala?',
      options: [
        QuizOption(text: 'Sí, claro', points: 10),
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
  '4': [
    'Planos',
    'Estructura',
    'Diseño',
    'Construcción',
  ],
  '5': [
    'Empatía',
    'Comportamiento',
    'Bienestar',
    'Mente',
  ],
  '7': [
    'Color',
    'Tipografía',
    'Imagen',
    'Composición',
  ],
  '8': [
    'Estrategia',
    'Liderazgo',
    'Gestión',
    'Decisión',
  ],
  '9': [
    'Impuestos',
    'Balance',
    'Auditoría',
    'Finanzas',
  ],
  '12': [
    'Puente',
    'Carretera',
    'Cálculo',
    'Proyección',
  ],
  '19': [
    'Mascota',
    'Salud animal',
    'Clínica',
    'Bienestar',
  ],
};