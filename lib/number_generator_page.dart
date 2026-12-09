import 'package:material_ui/material_ui.dart';

import 'dart:math';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() => _NumberGeneratorPageState();
}

class _NumberGeneratorPageState extends State<NumberGeneratorPage> {
    final Random random = Random();

  int leftNumber = 0;
  int rightNumber = 0;
  int correct = 0;
  int incorrect = 0;
  int round = 0;

  bool gameFinished = false;

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  void generateNumbers() {
    leftNumber = random.nextInt(100) + 1;
    rightNumber = random.nextInt(100) + 1;

    while (leftNumber == rightNumber) {
      rightNumber = random.nextInt(100) + 1;
    }
  }

  void checkAnswer(int selectedNumber) {
    if (gameFinished) return;

    int higherNumber = leftNumber > rightNumber ? leftNumber : rightNumber;

    setState(() {
      if (selectedNumber == higherNumber) {
        correct++;
      } else {
        incorrect++;
      }

      round++;

      if (round == 10) {
        gameFinished = true;
      } else {
        generateNumbers();
      }
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      round = 0;
      gameFinished = false;
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Number Generator "), centerTitle: true),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 40),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: gameFinished
                      ? null
                      : () => checkAnswer(leftNumber),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(130, 130),
                  ),
                  child: Text(
                    "$leftNumber",
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
                ElevatedButton(
                  onPressed: gameFinished
                      ? null
                      : () => checkAnswer(rightNumber),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(130, 130),
                  ),
                  child: Text(
                    "$rightNumber",
                    style: const TextStyle(fontSize: 40),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 40),
            const Text(
              "Result",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),
            Text(
              "Correct: $correct",
              style: const TextStyle(fontSize: 20, color: Colors.green),
            ),

            const SizedBox(height: 15),
            Text(
              "Incorrect: $incorrect",
              style: const TextStyle(fontSize: 20, color: Colors.red),
            ),

            const SizedBox(height: 10),

            Text("Round :$round/10", style: const TextStyle(fontSize: 18)),

            const SizedBox(height: 30),

            if (gameFinished)
              Column(
                children: [
                  Text(
                    correct >= 5 ? "You Win" : "You Lose",
                    style: const TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: resetGame,
                    child: const Text("Reset"),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}
