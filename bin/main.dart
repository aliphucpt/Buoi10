import 'dart:io';

import 'classroom.dart';
import 'student.dart';
import 'teacher.dart';

List<Classroom> classrooms = [];
List<Student> students = [];
List<Teacher> teachers = [];

// ===== NHẬP ĐIỂM =====
double inputScore(String subject) {
  while (true) {
    stdout.write('Nhập điểm $subject: ');

    double? score = double.tryParse(stdin.readLineSync()!);

    if (score != null && score >= 0 && score <= 10) {
      return score;
    }

    print('Điểm không hợp lệ!');
  }
}

// ===== HIỂN THỊ LỚP =====
void showClassrooms() {
  for (int i = 0; i < classrooms.length; i++) {
    print('$i. ${classrooms[i].name}');
  }
}
// ===== CHỌN LỚP =====
int chooseClassroom() {
  while (true) {
    stdout.write('Chọn lớp: ');

    int? index = int.tryParse(stdin.readLineSync()!);

    if (index != null && index >= 0 && index < classrooms.length) {
      return index;
    }

    print('Lớp không hợp lệ!');
  }
}
void main() {
  while (true) {
    print('''
========== QUẢN LÝ TRƯỜNG HỌC ==========
1. Tạo lớp học
2. Thêm giáo viên
3. Thêm học sinh
4. Danh sách giáo viên
5. Danh sách lớp
6. Tìm kiếm lớp
0. Thoát
========================================
''');

    stdout.write('Nhập lựa chọn: ');
    int choice = int.parse(stdin.readLineSync()!);

    switch (choice) {
      // ===== TẠO LỚP =====
      case 1:
        stdout.write('Nhập mã lớp: ');
        String id = stdin.readLineSync()!;

        stdout.write('Nhập tên lớp: ');
        String name = stdin.readLineSync()!;

        classrooms.add(Classroom(id, name));

        print('=> Tạo lớp thành công!');
         break;

      // ===== THÊM GIÁO VIÊN =====
      case 2:
        if (classrooms.isEmpty) {
          print('Chưa có lớp học!');
          break;
        }

        stdout.write('Nhập ID giáo viên: ');
        String id = stdin.readLineSync()!;

        stdout.write('Nhập tên giáo viên: ');
        String name = stdin.readLineSync()!;

        stdout.write('Nhập tuổi: ');
        int age = int.parse(stdin.readLineSync()!);

        stdout.write('Nhập giới tính: ');
        String gender = stdin.readLineSync()!;

        stdout.write('Nhập môn dạy: ');
        String subject = stdin.readLineSync()!;

        stdout.write('Nhập lương: ');
        double salary = double.parse(stdin.readLineSync()!);
         showClassrooms();

        int classIndex = chooseClassroom();

        Teacher teacher = Teacher(
          id,
          name,
          age,
          gender,
          subject,
          salary,
          classrooms[classIndex].name,
        );

        teachers.add(teacher);
        classrooms[classIndex].addTeacher(teacher);

        print('=> Thêm giáo viên thành công!');
        break;

      // ===== THÊM HỌC SINH =====
      case 3:
        if (classrooms.isEmpty) {
          print('Chưa có lớp học!');
          break;
        }
        stdout.write('Nhập ID học sinh: ');
        String id = stdin.readLineSync()!;

        stdout.write('Nhập tên học sinh: ');
        String name = stdin.readLineSync()!;

        stdout.write('Nhập tuổi: ');
        int age = int.parse(stdin.readLineSync()!);

        stdout.write('Nhập giới tính: ');
        String gender = stdin.readLineSync()!;

        showClassrooms();

        int classIndex = chooseClassroom();

        double math = inputScore('Toán');
        double literature = inputScore('Văn');
        double english = inputScore('Anh');
        Student student = Student(
          id,
          name,
          age,
          gender,
          classrooms[classIndex].name,
          math,
          literature,
          english,
        );

        students.add(student);
        classrooms[classIndex].addStudent(student);

        print('=> Thêm học sinh thành công!');
        break;
        // ===== DANH SÁCH GIÁO VIÊN =====
      case 4:
        for (var t in teachers) {
          t.displayInfo();
        }
        break;

      // ===== DANH SÁCH LỚP =====
      case 5:
        for (var c in classrooms) {
          print('Mã lớp: ${c.id} | Tên lớp: ${c.name}');
        }
        break;

      // ===== TÌM KIẾM LỚP =====
      case 6:
        if (classrooms.isEmpty) {
          print('Chưa có lớp học!');
          break;
        }

        showClassrooms();

        int classIndex = chooseClassroom();

        classrooms[classIndex].displayClassInfo();
        break;
         case 0:
        print('Thoát chương trình!');
        return;

      default:
        print('Lựa chọn không hợp lệ!');
    }
  }
}

        

