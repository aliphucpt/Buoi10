import 'person.dart';

class Teacher extends Person {
  String subject;
  double salary;
  String className;

  Teacher(
    String id,
    String name,
    int age,
    String gender,
    this.subject,
    this.salary,
    this.className,
  ) : super(id, name, age, gender);

  void displayInfo() {
    print('''
Tên: $name
Môn dạy: $subject
Lương: $salary
Phụ trách lớp: $className
''');
  }
}