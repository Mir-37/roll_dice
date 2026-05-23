import 'package:flutter/material.dart';
import 'dart:math';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var currentDiceRoll = 2;
  void rollDice() {
    setState(() {
      currentDiceRoll = randomizer.nextInt(6) + 1;
    });
    // print("the fuck?");
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      // mainAxisAlignment: MainAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          'assets/images/dice-$currentDiceRoll.png',
          width: 200,
        ),
        SizedBox(
          width: 20,
          height: 20,
        ),
        TextButton.icon(
          onPressed: rollDice,
          style: TextButton.styleFrom(
            padding: EdgeInsets.all(
              20,
            ),
            backgroundColor: Color.fromARGB(255, 206, 202, 0),
            textStyle: const TextStyle(
              fontSize: 18,
            ),
          ),
          icon: const Icon(
            Icons.rocket_launch,
            size: 22,
            color: Colors.black,
          ),
          label: const Text(
            'Roll the die',
            style: TextStyle(
              color: Colors.black,
            ),
          ),
        ),
      ],
    );
  }
}
