import 'package:dice_roll/dice_roller.dart';
import 'package:flutter/material.dart';

const Alignment start = Alignment.bottomLeft;
const Alignment end = Alignment.topRight;

class GradientContainer extends StatelessWidget{
  final Color color1;
  final Color color2;

  const GradientContainer(
    this.color1, 
    this.color2, 
    {super.key}
  );

  const GradientContainer.purple({super.key}):
    color1 = Colors.deepPurpleAccent,
    color2 = Colors.deepPurple;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: start,
          end: end,
          colors: [
            color1,
            color2
          ],
        )
      ),
      child: Center(
          child: DiceRoller(),
        ),
    );
  }

  void throwDice() {
    // --- 
  }
}