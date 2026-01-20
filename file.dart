import 'dart:io';

void main() {
  try {
    stdout.write("Enter the first number: ");
    String? input1 = stdin.readLineSync();

    if (input1 == null || input1.trim().isEmpty) {
      throw Exception("First number cannot be null or empty!");
    }
    int num1 = int.parse(input1);

    stdout.write("Enter the second number: ");
    String? input2 = stdin.readLineSync();

    if (input2 == null || input2.trim().isEmpty) {
      throw Exception("Second number cannot be null or empty!");
    }
    int num2 = int.parse(input2);

    int sum = num1 + num2;
    print("The sum of $num1 and $num2 is $sum");
  } catch (e) {
    print("Error: $e");
  }
}

