import 'dart:io';

void main() {
  int? age;
  print("How much are you old? :");
  age = int.parse(stdin.readLineSync()!);
  print("\nYou are $age years old!");
}
