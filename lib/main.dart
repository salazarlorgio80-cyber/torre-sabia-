import 'dart:async';
import 'dart:math';
import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Torre Sabia',
        theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.deepPurple),
        home: const GamePage(),
      );
}

class Question {
  final String text;
  final List<String> options;
  final int correct;
  const Question(this.text, this.options, this.correct);
}Question _q(String t, String ok, List<String> wrong, int seed) {
  final opts = [ok, ...wrong.take(3)]..shuffle(Random(seed));
  return Question(t, opts, opts.indexOf(ok));
}

List<String> _wrong(List<String> all, String ok, int i) =>
    [all[(i + 1) % all.length], all[(i + 7) % all.length], all[(i + 13) % all.length]]
        .where((e) => e != ok).toList();

final questions = _buildQuestions();

List<Question> _buildQuestions() {
  final qs = <Question>[];
  var seed = 1;

  // País | Capital | Continente
  const paises = [
    'Perú|Lima|América','Chile|Santiago|América','Argentina|Buenos Aires|América',
    'Brasil|Brasilia|América','Colombia|Bogotá|América','Ecuador|Quito|América',
    'Bolivia|Sucre|América','Venezuela|Caracas|América','México|Ciudad de México|América',
    'Estados Unidos|Washington|América','Canadá|Ottawa|América','Cuba|La Habana|América',
    'España|Madrid|Europa','Francia|París|Europa','Italia|Roma|Europa',
    'Alemania|Berlín|Europa','Portugal|Lisboa|Europa','Reino Unido|Londres|Europa',
    'Irlanda|Dublín|Europa','Países Bajos|Ámsterdam|Europa','Bélgica|Bruselas|Europa',
    'Suiza|Berna|Europa','Austria|Viena|Europa','Polonia|Varsovia|Europa',
    'Grecia|Atenas|Europa','Turquía|Ankara|Asia','Rusia|Moscú|Europa',
    'China|Pekín|Asia','Japón|Tokio|Asia','Corea del Sur|Seúl|Asia',
    'India|Nueva Delhi|Asia','Tailandia|Bangkok|Asia','Vietnam|Hanói|Asia',
    'Indonesia|Yakarta|Asia','Filipinas|Manila|Asia','Pakistán|Islamabad|Asia',
    'Irán|Teherán|Asia','Irak|Bagdad|Asia','Israel|Jerusalén|Asia',
    'Egipto|El Cairo|África','Nigeria|Abuya|África','Kenia|Nairobi|África',
    'Sudáfrica|Pretoria|África','Marruecos|Rabat|África','Argelia|Argel|África',
    'Australia|Canberra|Oceanía','Nueva Zelanda|Wellington|Oceanía',
    'Uruguay|Montevideo|América','Paraguay|Asunción|América','Panamá|Ciudad de Panamá|América',
    'Costa Rica|San José|América','Guatemala|Ciudad de Guatemala|América',
    'Suecia|Estocolmo|Europa','Noruega|Oslo|Europa','Dinamarca|Copenhague|Europa',
    'Finlandia|Helsinki|Europa','Islandia|Reikiavik|Europa','Ucrania|Kiev|Europa',
    'Rumania|Bucarest|Europa','Hungría|Budapest|Europa','Croacia|Zagreb|Europa',
  ];
  final caps = paises.map((e) => e.split('|')[1]).toList();
  final noms = paises.map((e) => e.split('|')[0]).toList();
  for (var i = 0; i < paises.length; i++) {
    final p = paises[i].split('|');
    qs.add(_q('¿Capital de ${p[0]}?', p[1], _wrong(caps, p[1], i), seed++));
    qs.add(_q('¿${p[1]} es capital de qué país?', p[0], _wrong(noms, p[0], i), seed++));
    qs.add(_q('¿En qué continente está ${p[0]}?', p[2],
        ['América','Europa','Asia','África','Oceanía'].where((e) => e != p[2]).toList(), seed++));
  }

  // Departamento | Capital (Perú)
  const peru = [
    'Amazonas|Chachapoyas','Áncash|Huaraz','Apurímac|Abancay','Arequipa|Arequipa',
    'Ayacucho|Ayacucho','Cajamarca|Cajamarca','Cusco|Cusco','Huancavelica|Huancavelica',
    'Huánuco|Huánuco','Ica|Ica','Junín|Huancayo','La Libertad|Trujillo',
    'Lambayeque|Chiclayo','Lima|Lima','Loreto|Iquitos','Madre de Dios|Puerto Maldonado',
    'Moquegua|Moquegua','Pasco|Cerro de Pasco','Piura|Piura','Puno|Puno',
    'San Martín|Moyobamba','Tacna|Tacna','Tumbes|Tumbes','Ucayali|Pucallpa',
  ];
  final pcaps = peru.map((e) => e.split('|')[1]).toList();
  for (var i = 0; i < peru.length; i++) {
    final p = peru[i].split('|');
    qs.add(_q('🇵🇪 ¿Capital de ${p[0]}?', p[1], _wrong(pcaps, p[1], i), seed++));
  }

  // Ciencia: pregunta | respuesta
  const ciencia = [
    '¿Planeta más grande?|Júpiter','¿Planeta rojo?|Marte','¿Planeta más cercano al Sol?|Mercurio',
    '¿Gas que respiramos para vivir?|Oxígeno','¿Fórmula del agua?|H2O',
    '¿Animal terrestre más rápido?|Guepardo','¿Animal más grande del mundo?|Ballena azul',
    '¿Ave que no vuela y nada?|Pingüino','¿Cuántas patas tiene una araña?|8',
    '¿Cuántos huesos tiene un adulto?|206','¿Órgano que bombea la sangre?|Corazón',
    '¿Metal líquido a temperatura ambiente?|Mercurio','¿Fuerza que nos atrae a la Tierra?|Gravedad',
    '¿Unidad de la fuerza?|Newton','¿Velocidad de la luz aprox.?|300 000 km/s',
    '¿Quién pintó la Mona Lisa?|Da Vinci','¿Autor de Don Quijote?|Cervantes',
    '¿Año de llegada a la Luna?|1969','¿Río más caudaloso del mundo?|Amazonas',
    '¿Montaña más alta del mundo?|Everest','¿Océano más grande?|Pacífico',
    '¿Desierto cálido más grande?|Sahara','¿País más grande del mundo?|Rusia',
    '¿Idioma más hablado como lengua materna?|Chino mandarín',
    '¿Cuántos jugadores de fútbol por equipo?|11','¿Cada cuántos años es el Mundial?|4',
    '¿Deporte de Wimbledon?|Tenis','¿Cuántos anillos olímpicos hay?|5',
  ];
  final resps = ciencia.map((e) => e.split('|')[1]).toList();
  for (var i = 0; i < ciencia.length; i++) {
    final p = ciencia[i].split('|');
    qs.add(_q(p[0], p[1], _wrong(resps, p[1], i), seed++));
  }

  // Matemática generada: cientos de combinaciones únicas
  for (var a = 3; a <= 19; a++) {
    for (var b = 3; b <= 19; b++) {
      final r = a * b;
      qs.add(_q('¿Cuánto es $a x $b?', '$r', ['${r + a}', '${r - b}', '${r + 10}'], seed++));
    }
  }
  for (var a = 25; a <= 400; a += 17) {
    for (var b = 13; b <= 200; b += 29) {
      final r = a + b;
      qs.add(_q('¿Cuánto es $a + $b?', '$r', ['${r + 10}', '${r - 10}', '${r + 1}'], seed++));
      final r2 = a - b;
      qs.add(_q('¿Cuánto es $a - $b?', '$r2', ['${r2 + 10}', '${r2 - 10}', '${r2 + 1}'], seed++));
    }
  }
  for (var a = 2; a <= 30; a++) {
    qs.add(_q('¿Cuánto es $a²?', '${a * a}', ['${a * a + a}', '${a * 2}', '${a * a - 1}'], seed++));
    qs.add(_q('¿Siguiente número? ${a * 2}, ${a * 2 + 3}, ${a * 2 + 6}, ...',
        '${a * 2 + 9}', ['${a * 2 + 8}', '${a * 2 + 10}', '${a * 2 + 12}'], seed++));
  }
  for (final p in [10, 20, 25, 50, 75]) {
    for (var n = 40; n <= 400; n += 40) {
      final r = n * p ~/ 100;
      qs.add(_q('¿Cuánto es el $p% de $n?', '$r', ['${r + 5}', '${r - 5}', '${r + 10}'], seed++));
    }
  }
  return qs;
}


  Question('¿Capital de Perú?', ['Cusco', 'Lima', 'Arequipa', 'Trujillo'], 1),
  Question('¿Cuántos lados tiene un hexágono?', ['5', '6', '7', '8'], 1),
  Question('¿Planeta más grande?', ['Saturno', 'Marte', 'Júpiter', 'Venus'], 2),
  Question('¿Quién pintó la Mona Lisa?', ['Picasso', 'Da Vinci', 'Van Gogh', 'Dalí'], 1),
  Question('¿Cuánto es 15 x 4?', ['45', '50', '60', '75'], 2),
  Question('¿Río más largo del mundo?', ['Nilo', 'Amazonas', 'Paraná', 'Misisipi'], 1),
  Question('¿En qué año llegó el hombre a la Luna?', ['1965', '1969', '1972', '1959'], 1),
  Question('¿Qué gas necesitamos para respirar?', ['CO2', 'Helio', 'Oxígeno', 'Nitrógeno'], 2),
  Question('¿Cuántos minutos tiene un día?', ['1240', '1440', '1600', '720'], 1),
  Question('¿Animal más rápido en tierra?', ['León', 'Caballo', 'Guepardo', 'Perro'], 2),
  Question('¿Capital de Francia?', ['Londres', 'París', 'Roma', 'Madrid'], 1),
  Question('¿Cuánto es 9 x 9?', ['72', '81', '90', '99'], 1),
  Question('¿Qué animal es el rey de la selva?', ['Tigre', 'Elefante', 'León', 'Gorila'], 2),
  Question('¿Cuántos continentes hay?', ['5', '6', '7', '8'], 2),
  Question('¿Color que sale de azul + amarillo?', ['Morado', 'Verde', 'Naranja', 'Rosa'], 1),
  Question('¿Cuántas patas tiene una araña?', ['6', '8', '10', '12'], 1),
  Question('¿Capital de Japón?', ['Seúl', 'Pekín', 'Tokio', 'Bangkok'], 2),
  Question('¿Cuánto es 100 - 37?', ['53', '63', '67', '73'], 1),
  Question('¿Qué deporte usa una raqueta y una red?', ['Fútbol', 'Tenis', 'Básquet', 'Boxeo'], 1),
  Question('¿Cuál es el océano más grande?', ['Atlántico', 'Índico', 'Ártico', 'Pacífico'], 3),
];

class GamePage extends StatefulWidget {
  const GamePage({super.key});
  @override
  State<GamePage> createState() => _GamePageState();
}

class _GamePageState extends State<GamePage> {
  final random = Random();
  late List<Question> deck;
  int index = 0, score = 0, streak = 0, best = 0, time = 10, maxTime = 10;
  double width = 1.0;
  List<double> tower = [1.0];
  int? selected;
  bool gameOver = false, started = false;
  Timer? timer;

  @override
  void dispose() { timer?.cancel(); super.dispose(); }

  void restart() {
    deck = [...questions]..shuffle(random);
    index = 0; score = 0; streak = 0;
    width = 1.0; tower = [1.0];
    selected = null; gameOver = false; started = true;
    startTimer();
    setState(() {});
  }

  void startTimer() {
    timer?.cancel();
    maxTime = max(5, 10 - (score ~/ 10));
    time = maxTime;
    timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (time == 0) {
        answer(-1);
      } else {
        setState(() => time--);
      }
    });
  }

  void answer(int i) {
    if (selected != null || gameOver) return;
    timer?.cancel();
    final correct = i == deck[index].correct;
    setState(() {
      selected = i;
      if (correct) {
        score++;
        streak++;
        if (score > best) best = score;
        if (streak % 3 == 0) width = min(1.0, width + 0.15);
      } else {
        streak = 0;
        width -= 0.25;
      }
      if (width <= 0.1) {
        gameOver = true;
      } else {
        tower.add(width);
      }
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted || gameOver) return;
      setState(() {
        selected = null;
        index++;
        if (index >= deck.length) {
          deck.shuffle(random);
          index = 0;
        }
      });
      startTimer();
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!started) {
      return Scaffold(body: Center(child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('🗼', style: TextStyle(fontSize: 90)),
          const Text('Torre Sabia', style: TextStyle(fontSize: 38, fontWeight: FontWeight.bold)),
          const Padding(
            padding: EdgeInsets.all(24),
            child: Text('Responde bien para subir.\nSi fallas, tu torre se achica.\n¿Hasta qué piso llegas?',
                textAlign: TextAlign.center, style: TextStyle(fontSize: 17)),
          ),
          FilledButton(
            onPressed: restart,
            child: const Padding(padding: EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                child: Text('JUGAR', style: TextStyle(fontSize: 20))),
          ),
        ],
      )));
    }

    final q = deck[index];
    final visible = tower.asMap().entries.toList().reversed.take(12);
    return Scaffold(
      appBar: AppBar(title: const Text('🗼 Torre Sabia'), actions: [
        Padding(padding: const EdgeInsets.all(16),
            child: Text('🏆 $score  ⭐ $best  🔥 $streak  ⏱ $time')),
      ]),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(children: [
          Expanded(child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: visible.map((e) => Container(
              width: 260 * e.value, height: 22,
              margin: const EdgeInsets.only(bottom: 3),
              decoration: BoxDecoration(
                color: Colors.primaries[e.key % Colors.primaries.length],
                borderRadius: BorderRadius.circular(6),
              ),
            )).toList(),
          )),
          const SizedBox(height: 20),
          if (gameOver) ...[
            Text('💥 ¡Se cayó! Llegaste a $score pisos',
                style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text('Tu récord: $best pisos'),
            const SizedBox(height: 16),
            FilledButton(onPressed: restart, child: const Text('Jugar otra vez')),
          ] else ...[
            LinearProgressIndicator(value: time / maxTime),
            const SizedBox(height: 16),
            Text(q.text, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            ...List.generate(4, (i) {
              Color? color;
              if (selected != null) {
                if (i == q.correct) color = Colors.green;
                else if (i == selected) color = Colors.red;
              }
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: SizedBox(width: double.infinity, child: FilledButton(
                  style: FilledButton.styleFrom(backgroundColor: color, padding: const EdgeInsets.all(16)),
                  onPressed: () => answer(i),
                  child: Text(q.options[i], style: const TextStyle(fontSize: 17)),
                )),
              );
            }),
          ],
        ]),
      ),
    );
  }
}
