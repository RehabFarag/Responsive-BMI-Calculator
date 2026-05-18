sealed class InputscreenStates {}

class InitialStates extends InputscreenStates {}

class UpdatedStates extends InputscreenStates {
  final String gender;
  final double height;
  final int weight;
  final int age;

  UpdatedStates({
    required this.gender,
    required this.height,
    required this.weight,
    required this.age,
  });

  UpdatedStates copyWith({
    String? gender,
    double? height,
    int? weight,
    int? age,
  }) {
    return UpdatedStates(
      gender: gender ?? this.gender,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
    );
  }
}


