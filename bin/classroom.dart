import 'student.dart';
import 'teacher.dart';

class Classroom {
  String id;
  String name;

  Teacher? teacher;
  List<Student> students = [];

  Classroom(this.id, this.name);

  void addTeacher(Teacher teacher) {
    this.teacher = teacher;
  }

  void addStudent(Student student) {
    students.add(student);
  }

  void displayClassInfo() {
    print('===== THÔNG TIN LỚP =====');
    print('Tên lớp: $name');

    if (teacher != null) {
      print('Giáo viên: ${teacher!.name}');
    }

    print('----- DANH SÁCH HỌC SINH -----');

    for (var s in students) {
      s.displayInfo();
    }
  }
}
