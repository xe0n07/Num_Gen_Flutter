
import 'dart:math';

import 'package:material_ui/material_ui.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int num1 = 0;
  int num2 = 0;
  int correct = 0;
  int incorrect = 0;
  String message = "";

  @override
  void initState() {
    super.initState();
    generateNumbers();
  }

  // Random numbers from 1-100, regenerates if same
  void generateNumbers() {
    num1 = Random().nextInt(100) + 1;
    num2 = Random().nextInt(100) + 1;
    while (num1 == num2) {
      num2 = Random().nextInt(100) + 1;
    }
  }

  // Called when user taps a number
  void pickNumber(int picked, int other) {
    if (correct + incorrect == 10) return; // game over

    setState(() {
      if (picked > other) {
        correct++;
      } else {
        incorrect++;
      }

      if (correct + incorrect == 10) {
        if (correct > 5) {
          message = "You Won!";
        } else if (correct == 5) {
          message = "It's a Tie!";
        } else {
          message = "You Lose!";
        }
      } else {
        generateNumbers();
      }
    });
  }

  void resetGame() {
    setState(() {
      correct = 0;
      incorrect = 0;
      message = "";
      generateNumbers();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Number Generator"),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text(
              "Pick the greater number",
              style: TextStyle(fontSize: 20),
            ),
            const SizedBox(height: 30),

            // Two number buttons
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: () => pickNumber(num1, num2),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(100, 100),
                  ),
                  child: Text("$num1", style: const TextStyle(fontSize: 30)),
                ),
                ElevatedButton(
                  onPressed: () => pickNumber(num2, num1),
                  style: ElevatedButton.styleFrom(
                    minimumSize: const Size(100, 100),
                  ),
                  child: Text("$num2", style: const TextStyle(fontSize: 30)),
                ),
              ],
            ),
            const SizedBox(height: 40),

            // Result section
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.black),
              ),
              child: Column(
                children: [
                  const Text(
                    "Result",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 10),
                  Text("Correct : $correct", style: const TextStyle(fontSize: 18)),
                  Text("Incorrect : $incorrect", style: const TextStyle(fontSize: 18)),
                  // Text("Round : ${correct + incorrect} / 10"),
                ],
              ),
            ),
            const SizedBox(height: 20),

            Text(
              message,
              style: const TextStyle(fontSize: 26, color: Colors.blue),
            ),
            const SizedBox(height: 20),

            ElevatedButton(
              onPressed: resetGame,
              child: const Text("Reset"),
            ),
          ],
        ),
      ),
    );
  }
}