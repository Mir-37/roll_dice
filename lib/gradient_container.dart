import 'package:flutter/material.dart';
import 'package:udemy_flutter/dice_roller.dart';

const Alignment startAlignment = Alignment.topLeft;
const Alignment endAlignment = Alignment.bottomLeft;

class GradientContainer extends StatelessWidget {
  final List<Color> gradColors;

  const GradientContainer({super.key, required this.gradColors});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: gradColors,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(
        // child: StyledText('Hello pos 2'),
        child: DiceRoller(),
      ),
    );
  }
}

/*

*/
