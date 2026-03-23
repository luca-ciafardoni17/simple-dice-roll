import 'dart:math';

import 'package:flutter/material.dart';

class DiceRoller extends StatefulWidget{
  const DiceRoller({super.key});

  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller>{
  final randomizer = Random();
  var resultDice = "assets/images/dice-1.png";

  void throwDice() {
    setState(() {
      var roll = randomizer.nextInt(6) + 1;
      resultDice = "assets/images/dice-$roll.png";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset(
          resultDice,
          width: 200,
        ),
        const SizedBox(
          height: 20
        ),
        TextButton(
          onPressed: throwDice,
          style: TextButton.styleFrom(
            foregroundColor: Colors.white,
            textStyle: TextStyle(
              color: Colors.white,
              fontSize: 28
            )
          ),
          child: Text(
            "Throw",
          )
        )
      ],
    );
  }

}