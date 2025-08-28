/**Jayvee S. Libres 
Bsit- it 303 */

import 'dart:io';

/// Student Grade Evaluator

void main() {
  // --- Constants ---
  const double passingGrade = 60.0; 
  const double assignmentWeight = 0.2; 
  const double midtermWeight = 0.3;    
  const double finalExamWeight = 0.5;  

  // --- Asking student's name ---
  stdout.write("Enter student's name: ");
  String name = stdin.readLineSync() ?? "Unknown";

  // --- assignment score ---
  double assignment;
  try {
    stdout.write("Enter assignment score: ");
    assignment = double.parse(stdin.readLineSync()!);
  } catch (e) {
    print("Invalid input! Please enter a number.");
    return;
  }

  // ---  midterm score ---
  double midterm;
  try {
    stdout.write("Enter midterm score: ");
    midterm = double.parse(stdin.readLineSync()!);
  } catch (e) {
    print("Invalid input! Please enter a number.");
    return;
  }

  // --- Get final exam score ---
  double finalExam;
  try {
    stdout.write("Enter final exam score: ");
    finalExam = double.parse(stdin.readLineSync()!);
  } catch (e) {
    print("Invalid input! Please enter a number.");
    return;
  }

  // --- Computing final grade ---
  double finalGrade = (assignment * assignmentWeight) +
                      (midterm * midtermWeight) +
                      (finalExam * finalExamWeight);

  // --- Check if passed or failed ---
  if (finalGrade >= passingGrade) {
    print("\n$name's Final Grade: ${finalGrade.toStringAsFixed(1)} -> Passed ");
  } else {
    print("\n$name's Final Grade: ${finalGrade.toStringAsFixed(1)} -> Failed ");
  }
}