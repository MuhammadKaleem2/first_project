import 'dart:io';

class Student {
  String name;
  int rollNumber;
  double marks;

  Student(this.name, this.rollNumber, this.marks);

  void displayInfo() {
    print('\n--- Student Information ---');
    print('Name: $name');
    print('Roll Number: $rollNumber');
    print('Marks: $marks');
  }
}

void main() {
  List<Student> students = [];

  while (true) {
    print('\n===== STUDENT MANAGEMENT SYSTEM =====');
    print('1. Add Student');
    print('2. View All Students');
    print('3. Exit');
    print('Enter your choice:');

    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        print('Enter student name:');
        String name = stdin.readLineSync() ?? '';

        print('Enter roll number:');
        int rollNumber = int.parse(stdin.readLineSync() ?? '0');

        print('Enter marks:');
        double marks = double.parse(stdin.readLineSync() ?? '0');

        students.add(Student(name, rollNumber, marks));
        print('Student added successfully!');
        break;

      case '2':
        if (students.isEmpty) {
          print('No students found!');
        } else {
          for (var student in students) {
            student.displayInfo();
          }
        }
        break;

      case '3':
        print('Thank you for using the system!');
        return;

      default:
        print('Invalid choice! Please try again.');
    }
  }
}
