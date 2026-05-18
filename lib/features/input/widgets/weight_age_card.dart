import 'package:bmi/core/colors_manager.dart';
import 'package:bmi/core/style_manager.dart';
import 'package:bmi/features/input/cubit/inputscreen_cubit.dart';
import 'package:bmi/features/input/cubit/inputscreen_states.dart';
import 'package:bmi/features/input/widgets/add_remove_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class WeightAgeCard extends StatelessWidget {
  final bool isAge;
  const WeightAgeCard({super.key, required this.isAge});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InputscreenCubit, InputscreenStates>(
      builder: (context, state) {
        final width = MediaQuery.of(context).size.width;
        final height = MediaQuery.of(context).size.height;

        final myCubit = context.read<InputscreenCubit>();
        return Container(
          width: width / 2 - 4 * 10,
          height: height / 3,
          margin: EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10),
            color: ColorsManager.secondaryColor,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Text(isAge ? 'Age' : 'Weight', style: StyleManager.greyFont),
              Text(
                isAge
                    ? myCubit.current.age.toString()
                    : myCubit.current.weight.toString(),
                style: StyleManager.bigFontWhite,
              ),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  AddRemoveButton(icon: Icons.add, isAge: isAge),
                  AddRemoveButton(icon: Icons.remove, isAge: isAge),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
