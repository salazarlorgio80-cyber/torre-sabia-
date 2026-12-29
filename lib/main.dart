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
}

const questions = [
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