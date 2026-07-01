import 'dart:io';
import 'student_manager.dart';

void showMenu() => print("""
===== Student Information Manager =====

1. Add Student
2. View Students
3. Search Student
4. Delete Student
5. Exit
""");

void main() {
  StudentManager manager = StudentManager();

  while (true) {
    showMenu();

    stdout.write("Enter Your Choice: ");
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      case 1:
        manager.addStudent();
        break;

      case 2:
        manager.viewStudents();
        break;

      case 3:
        manager.searchStudent();
        break;

      case 4:
        manager.deleteStudent();
        break;

      case 5:
        print("Thank You!");
        return;

      default:
        print("Invalid Choice!");
    }
  }
}
