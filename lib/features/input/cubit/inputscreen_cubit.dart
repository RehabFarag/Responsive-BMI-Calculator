import 'package:bmi/features/input/cubit/inputscreen_states.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class InputscreenCubit extends Cubit<InputscreenStates> {
  InputscreenCubit()
    : super(UpdatedStates(gender: '', height: 150, weight: 60, age: 26));

  UpdatedStates get current {
    if (state is UpdatedStates) {
      return state as UpdatedStates;
    }
    throw Exception("State is not UpdatedStates");
  }

  void changeGender(String gender) {
    emit(current.copyWith(gender: gender));
  }

  void changeHeight(double height) {
    emit(current.copyWith(height: height));
  }

  void incrementWeight() {
    emit(current.copyWith(weight: current.weight + 1));
  }

  void decrementWeight() {
    emit(current.copyWith(weight: current.weight - 1));
  }

  void incrementAge() {
    emit(current.copyWith(age: current.age + 1));
  }

  void decrementAge() {
    emit(current.copyWith(age: current.age - 1));
  }

  double calculateBMI() {
    final height = current.height / 100;
    final result = current.weight / (height * height);
    return result;
  }

  BMIState getBMIResultText(double bmi) {
    if (bmi < 18.5) {
      return BMIState(
        status: 'Underweight',
        description: 'You have a lower than normal body weight.',
        color: Colors.blue,
      );
    } else if (bmi < 25) {
      return BMIState(
        status: 'Normal',
        description: 'You have a normal body weight. Good job!',
        color: Colors.green,
      );
    } else if (bmi < 30) {
      return BMIState(
        status: 'Overweight',
        description: 'You have a higher than normal body weight.',
        color: Colors.orange,
      );
    } else {
      return BMIState(
        status: 'Obese',
        description: 'Try to exercise more.',
        color: Colors.red,
      );
    }
  }
}

class BMIState {
  final String status;
  final String description;
  final Color color;
  BMIState({
    required this.status,
    required this.description,
    required this.color,
  });
}
