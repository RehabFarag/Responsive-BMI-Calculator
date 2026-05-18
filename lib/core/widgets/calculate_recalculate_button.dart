import 'package:bmi/core/colors_manager.dart';
import 'package:bmi/core/style_manager.dart';
import 'package:bmi/features/input/cubit/inputscreen_cubit.dart';
import 'package:bmi/features/input/cubit/inputscreen_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class CalulateRecalculateButton extends StatelessWidget {
  final String buttonText;
  const CalulateRecalculateButton({super.key, required this.buttonText});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return BlocBuilder<InputscreenCubit, InputscreenStates>(
      builder: (context, state) {
        final myCubit = context.read<InputscreenCubit>();
        return MaterialButton(
          minWidth: width,
          height: height / 8,
          onPressed: () {
            if (buttonText == 'Calculate') {
              Navigator.pushNamed(
                context,
                'result',
                arguments: {
                  'result': myCubit.calculateBMI(),
                  'resultText': myCubit.getBMIResultText(
                    myCubit.calculateBMI(),
                  ),
                },
              );
            } else if (buttonText == 'Re - Calculate') {
              Navigator.pop(context);
            }
          },
          color: ColorsManager.pinkColor,
          child: Text(buttonText, style: StyleManager.calculateStyle),
        );
      },
    );
  }
}
