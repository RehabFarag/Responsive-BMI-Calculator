import 'package:bmi/core/colors_manager.dart';
import 'package:bmi/core/style_manager.dart';
import 'package:bmi/features/input/cubit/inputscreen_cubit.dart';
import 'package:bmi/features/input/cubit/inputscreen_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class GenderCard extends StatelessWidget {
  final String genderType;
  final IconData genderIcon;

  const GenderCard({
    super.key,
    required this.genderType,
    required this.genderIcon,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InputscreenCubit, InputscreenStates>(
      builder: (context, state) {
        final width = MediaQuery.of(context).size.width;
        final height = MediaQuery.of(context).size.height;

        final myCubit = context.read<InputscreenCubit>();
        return GestureDetector(
          onTap: () {
            myCubit.changeGender(genderType);
          },
          child: Container(
            width: width / 2 - 4 * 10,
            height: height / 3,
            margin: EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(10),
              color: myCubit.current.gender == genderType
                  ? ColorsManager.pinkColor
                  : ColorsManager.secondaryColor,
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                Icon(genderIcon, size: 150, color: Colors.white),
                Text(genderType, style: StyleManager.greyFont),
              ],
            ),
          ),
        );
      },
    );
  }
}
