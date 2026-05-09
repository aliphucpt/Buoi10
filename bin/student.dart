import 'person.dart';

class Student extends Person {
  String className;

  double math;
  double literature;
  double english;

  Student(
    String id,
    String name,
    int age,
    String gender,
    this.className,
    this.math,
    this.literature,
    this.english,
  ) : super(id, name, age, gender);

  double averageScore() {
    return (math + literature + english) / 3;
  }

  String rank() {
    double avg = averageScore();

    if (avg >= 8) {
      return 'Giỏi';
    } else if (avg >= 6.5) {
      return 'Khá';
    } else if (avg >= 5) {
      return 'Trung bình';
    } else {
      return 'Yếu';
    }
  }

  void displayInfo() {
    print('''
Tên: $name
Lớp: $className
Toán: $math
Văn: $literature
Anh: $english
ĐTB: ${averageScore().toStringAsFixed(2)}
Xếp loại: ${rank()}
''');
  }
}
