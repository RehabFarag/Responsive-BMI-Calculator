import 'package:bmi/core/colors_manager.dart';
import 'package:bmi/core/style_manager.dart';
import 'package:bmi/core/widgets/calculate_recalculate_button.dart';
import 'package:bmi/features/input/cubit/inputscreen_cubit.dart';
import 'package:bmi/features/input/cubit/inputscreen_states.dart';
import 'package:bmi/features/input/widgets/gender_card.dart';
import 'package:bmi/features/input/widgets/weight_age_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class InputScreen extends StatelessWidget {
  const InputScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    

    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          title: Text('BMI Calculator', style: StyleManager.whiteBoldFont),
          centerTitle: true,
          backgroundColor: ColorsManager.primaryColor,
          elevation: 10,
          shadowColor: Colors.black,
        ),
        body: SingleChildScrollView(
          child: Container(
            color: ColorsManager.primaryColor,
            width: width,
            child: Column(
              children: [
                Row(
                  // gender
                  mainAxisAlignment: MainAxisAlignment.spaceAround,

                  children: [
                    GenderCard(genderType: 'Male', genderIcon: Icons.male),
                    GenderCard(genderType: 'Female', genderIcon: Icons.female),
                  ],
                ),

                BlocBuilder<InputscreenCubit, InputscreenStates>(
                  builder: (context, state) {
                    final myCubit = context.read<InputscreenCubit>();

                    return Container(
                      //height
                      width: width,
                      height: 189.h,
                      margin: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        color: ColorsManager.secondaryColor,
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Text('Height', style: StyleManager.greyFont),
                          Text(
                            '${myCubit.current.height.toInt()}cm',
                            style: StyleManager.bigFontWhite,
                          ),
                          Slider(
                            min: 100,
                            max: 200,
                            value: myCubit.current.height,
                            activeColor: ColorsManager.pinkColor,
                            onChanged: (value) {
                              myCubit.changeHeight(value);
                            },
                          ),
                        ],
                      ),
                    );
                  },
                ),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    WeightAgeCard(isAge: false),
                    WeightAgeCard(isAge: true),
                  ],
                ),

                CalulateRecalculateButton(buttonText: 'Calculate'),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
