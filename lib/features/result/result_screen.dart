import 'package:bmi/core/colors_manager.dart';
import 'package:bmi/core/style_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ResultScreen extends StatelessWidget {
  const ResultScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    final args =
        ModalRoute.of(context)!.settings.arguments as Map<String, dynamic>;
    final result = args['result'] as double;
    final resultData = args['resultText'];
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
            width: width,

            color: ColorsManager.primaryColor,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Text('Your Result', style: StyleManager.bigFontWhite),
                ),
                Container(
                  width: width,
                  height: height * 3 / 4,
                  margin: EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: ColorsManager.secondaryColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        resultData.status,
                        style: TextStyle(
                          color: resultData.color,
                          fontSize: 20.sp,
                          fontWeight: FontWeight(700),
                        ),
                      ),
                      SizedBox(height: 50),
                      Text(
                        result.toStringAsFixed(1),
                        style: StyleManager.bigFontWhite,
                      ),
                      SizedBox(height: 50),

                      Text(
                        resultData.description,
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16.sp,
                          fontWeight: FontWeight(500),
                        ),
                      ),
                    ],
                  ),
                ),

                // CalulateRecalculateButton(buttonText: 'Re - Calculate')
                MaterialButton(
                  minWidth: width,
                  height: height / 8,
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  color: ColorsManager.pinkColor,
                  child: Text(
                    'Re - Calculate',
                    style: StyleManager.calculateStyle,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
