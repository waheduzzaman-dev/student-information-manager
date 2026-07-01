import 'dart:io';
import 'student.dart';

class StudentManager {
  List<Student> students = [];

  void addStudent() {
    print("\nEnter Student Name:");
    String name = stdin.readLineSync()!;

    print("Enter Student ID:");
    String id = stdin.readLineSync()!;

    print("Enter Student Age:");
    int age = int.parse(stdin.readLineSync()!);

    students.add(Student(name, id, age));

    print("\nStudent Added Successfully\n");
  }

  void viewStudents() {
    if (students.isEmpty) {
      print("\nNo Student Found.\n");
      return;
    }

    print("\n===== Student List =====");

    students.forEach((student) => student.displayInfo());
  }

  void searchStudent() {
    print("\nEnter Student ID:");
    String id = stdin.readLineSync()!;

    bool found = false;

    for (var student in students) {
      if (student.id == id) {
        student.displayInfo();
        found = true;
        break;
      }
    }

    if (!found) {
      print("Student Not Found.");
    }
  }

  void deleteStudent() {
    print("\nEnter Student ID:");
    String id = stdin.readLineSync()!;

    int before = students.length;

    students.removeWhere((student) {
      return student.id == id;
    });

    if (students.length < before) {
      print("Student Deleted Successfully.");
    } else {
      print("Student Not Found.");
    }
  }
}
