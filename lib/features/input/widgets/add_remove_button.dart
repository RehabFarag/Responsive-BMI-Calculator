import 'package:bmi/features/input/cubit/inputscreen_cubit.dart';
import 'package:bmi/features/input/cubit/inputscreen_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class AddRemoveButton extends StatelessWidget {
  final IconData icon;
  final bool isAge;
  const AddRemoveButton({super.key, required this.icon, required this.isAge});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<InputscreenCubit, InputscreenStates>(
      builder: (context, state) {
        final width = MediaQuery.of(context).size.width;
        final height = MediaQuery.of(context).size.height;
        final myCubit = context.read<InputscreenCubit>();
        return Container(
          width: width * 42 / 360,
          height: height * 42 / 800,
          decoration: BoxDecoration(
            color: Colors.grey,
            borderRadius: BorderRadius.circular(width * 21 / 360),
          ),
          child: IconButton(
            onPressed: () {
              if (icon == Icons.add && isAge) {
                myCubit.incrementAge();
              } else if (icon == Icons.add && !isAge) {
                myCubit.incrementWeight();
              } else if (icon == Icons.remove && isAge) {
                myCubit.decrementAge();
              } else {
                myCubit.decrementWeight();
              }
            },
            icon: Icon(icon, color: Colors.white, size: width * 20 / 360),
          ),
        );
      },
    );
  }
}
