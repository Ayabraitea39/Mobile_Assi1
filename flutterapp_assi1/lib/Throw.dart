import 'dart:math';

import 'package:flutter/material.dart';

class Throw extends StatefulWidget {
  const Throw({super.key});

  @override
  State<Throw> createState() {
    return _ThrowState();
  }
}

class _ThrowState extends State<Throw> {
  String userchoice = '❓';
  String ComputerChoice = '❓';
  int userScore = 0;
  int computerScore = 0;
  String result = '';

  final List<String> choices = ['✌️', '✋', '✊'];

  void userChoiceMade(String Choice) {
    String compChoice = choices[Random().nextInt(3)];

    String gameResult = getResult(Choice, compChoice);

    setState(() {
      userchoice = Choice;
      ComputerChoice = compChoice;
      result = gameResult;
    });
  }

  void resetGame() {
    setState(() {
      userchoice = ' ';
      ComputerChoice = ' ';
      userScore = 0;
      computerScore = 0;
      result = '';
    });
  }

  String getResult(String user, String comp) {
    if (user == comp) {
      return 'It is a Tie 😐';
    } else if ((user == '✊' && comp == '✌️') ||
        (user == '✋' && comp == '✊') ||
        (user == '✌️' && comp == '✋')) {
      userScore++;
      return 'You Win 😎';
    } else {
      computerScore++;
      return 'You Lose 😢';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          'Lets Play Rock-Paper-Scissors!',
          style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
        ),

        const SizedBox(height: 40),
        Text('You: $userchoice', style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 10),
        Text('Computer: $ComputerChoice', style: const TextStyle(fontSize: 20)),
        const SizedBox(height: 30),

        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: () => userChoiceMade('✊'),
              child: Image.asset(
                'assets/images/pic3.png',
                width: 90,
                height: 90,
              ),
            ),
            const SizedBox(width: 20),
            GestureDetector(
              onTap: () => userChoiceMade('✌️'),
              child: Image.asset(
                'assets/images/pic1.png',
                width: 90,
                height: 90,
              ),
            ),
            const SizedBox(width: 20),
            GestureDetector(
              onTap: () => userChoiceMade('✋'),
              child: Image.asset(
                'assets/images/pic2.png',
                width: 90,
                height: 90,
              ),
            ),
          ],
        ),

        const SizedBox(height: 30),
        Text(
          result,
          style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Text(
          'Your Score: $userScore    Computer Score: $computerScore',
          style: const TextStyle(fontSize: 18),
        ),
        const SizedBox(height: 30),
        IconButton(
          onPressed: resetGame,
          icon: const Icon(Icons.refresh),
          iconSize: 50,
          color: Colors.red,
          tooltip: 'Reset Game',
        ),
      ],
    );
  }
}
