class RegulationTopic {
  final String category;
  final String title;
  final String explanation;

  const RegulationTopic({
    required this.category,
    required this.title,
    required this.explanation,
  });
}

/// Explicaciones propias, en lenguaje sencillo, de las reglas más
/// consultadas por aficionados. No es el texto oficial de la FIA
/// (ese cambia cada año y se publica en fia.com); esto es un glosario
/// de referencia rápida que puedes ir ampliando tú mismo.
const List<RegulationTopic> regulationTopics = [
  RegulationTopic(
    category: 'Banderas',
    title: 'Bandera roja',
    explanation:
        'Detiene la sesión por completo. Se usa cuando la pista no es segura '
        '(accidente grave, mal clima, obstrucción). Todos los pilotos deben '
        'reducir la velocidad y dirigirse a boxes o a la zona indicada.',
  ),
  RegulationTopic(
    category: 'Banderas',
    title: 'Bandera amarilla',
    explanation:
        'Indica peligro cercano a la pista. Una amarilla significa reducir '
        'velocidad y no adelantar en esa zona; doble amarilla obliga a estar '
        'listo para detenerse por completo.',
  ),
  RegulationTopic(
    category: 'Banderas',
    title: 'Bandera azul',
    explanation:
        'Se muestra a un piloto que está por ser doblado (alcanzado por otro '
        'que va una vuelta o más adelante). Debe ceder el paso lo antes posible.',
  ),
  RegulationTopic(
    category: 'Penalizaciones',
    title: 'Drive-through',
    explanation:
        'El piloto debe entrar a pits, recorrer el carril completo sin '
        'detenerse y volver a pista. Se usa para infracciones moderadas.',
  ),
  RegulationTopic(
    category: 'Penalizaciones',
    title: 'Stop and go (10s)',
    explanation:
        'El piloto entra a su box, se detiene 10 segundos sin recibir '
        'servicio, y regresa a pista. Más severa que el drive-through.',
  ),
  RegulationTopic(
    category: 'Penalizaciones',
    title: 'Penalización en tiempo',
    explanation:
        'Se suman segundos (normalmente 5 o 10) al tiempo total de carrera '
        'del piloto, aplicados después de que cruza la meta si no puede '
        'cumplirla en un pit stop.',
  ),
  RegulationTopic(
    category: 'Penalizaciones',
    title: 'Puntos de superlicencia',
    explanation:
        'Cada infracción grave suma puntos en la licencia del piloto. Al '
        'acumular 12 puntos en 12 meses, se recibe una carrera de suspensión.',
  ),
  RegulationTopic(
    category: 'Técnico',
    title: 'DRS (Drag Reduction System)',
    explanation:
        'Sistema que abre el alerón trasero para reducir resistencia y '
        'ganar velocidad en rectas. Solo se puede usar en zonas designadas, '
        'y si el piloto está a menos de 1 segundo del auto de adelante '
        '(en la mayoría de las sesiones).',
  ),
  RegulationTopic(
    category: 'Técnico',
    title: 'Parc fermé',
    explanation:
        'Periodo tras la clasificación (y durante la carrera) en que los '
        'autos no pueden modificarse mecánicamente sin sanción, para '
        'garantizar que compiten con la configuración que clasificaron.',
  ),
  RegulationTopic(
    category: 'Técnico',
    title: 'Peso mínimo del auto',
    explanation:
        'La FIA establece un peso mínimo (incluyendo al piloto) que el '
        'auto debe cumplir en todo momento de la sesión; competir por '
        'debajo de ese límite es motivo de descalificación.',
  ),
  RegulationTopic(
    category: 'Puntuación',
    title: 'Sistema de puntos',
    explanation:
        'Los primeros 10 clasificados en carrera puntúan: 25-18-15-12-10-8-6-4-2-1. '
        'El punto extra por vuelta rápida se otorga solo si ese piloto termina '
        'entre los 10 primeros.',
  ),
  RegulationTopic(
    category: 'Puntuación',
    title: 'Sprint',
    explanation:
        'Carrera corta (aprox. 100 km) que se corre el sábado en fines de '
        'semana seleccionados. Otorga puntos reducidos (8-7-6-5-4-3-2-1) '
        'a los 8 primeros, independientes de los de la carrera principal.',
  ),
  RegulationTopic(
    category: 'Clasificación',
    title: 'Formato Q1, Q2, Q3',
    explanation:
        'Q1 (18 min): todos los pilotos, eliminados los 5 más lentos. '
        'Q2 (15 min): 15 pilotos, eliminados 5 más. Q3 (12 min): 10 '
        'pilotos definen la pole y el resto de la primera línea de la parrilla.',
  ),
];

List<String> get regulationCategories =>
    regulationTopics.map((e) => e.category).toSet().toList();
