import 'dart:io';

class Person {
  int id;
  String name;
  int age;
  String gender;

  Person(this.id, this.name, this.age, this.gender);
}

class Student extends Person {
  String grade;
  double score;

  Student(int id, String name, int age, String gender, this.grade, this.score)
      : super(id, name, age, gender);

  void displayInfo() {
    print('Student: $name, Age: $age, Gender: $gender, Grade: $grade, Score: $score');
  }
}

class Teacher extends Person {
  String subject;
  double salary;

  Teacher(int id, String name, int age, String gender, this.subject, this.salary)
      : super(id, name, age, gender);

  void displayInfo() {
    print('Teacher: $name, Age: $age, Gender: $gender, Subject: $subject, Salary: $salary');
  }
}

class Classroom {
  int id;
  String name;
  List<Student> students = [];
  Teacher? teacher;

  Classroom(this.id, this.name);

  void addStudent(Student student) {
    students.add(student);
  }

  void assignTeacher(Teacher t) {
    teacher = t;
  }

  void displayInfo() {
    print('Classroom: $name');
    if (teacher != null) {
      print('Teacher in charge:');
      teacher!.displayInfo();
    } else {
      print('No teacher assigned yet.');
    }
    
    if (students.isEmpty) {
      print('No students in this classroom.');
    } else {
      print('Students in this classroom:');
      for (var s in students) {
        s.displayInfo();
      }
    }
  }
}

class SchoolManagementSystem {
  List<Student> students = [];
  List<Teacher> teachers = [];
  List<Classroom> classrooms = [];
  int nextStudentId = 1;
  int nextTeacherId = 1;
  int nextClassroomId = 1;

  // Thêm học sinh mới
  void addStudent() {
    print('\n===== THÊM HỌC SINH MỚI =====');
    stdout.write('Nhập tên học sinh: ');
    String name = stdin.readLineSync() ?? '';
    
    stdout.write('Nhập tuổi: ');
    int age = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    
    stdout.write('Nhập giới tính (Nam/Nữ): ');
    String gender = stdin.readLineSync() ?? '';
    
    stdout.write('Nhập lớp: ');
    String grade = stdin.readLineSync() ?? '';
    
    stdout.write('Nhập điểm: ');
    double score = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;
    
    students.add(Student(nextStudentId++, name, age, gender, grade, score));
    print('Đã thêm học sinh thành công!');
  }

  // Thêm giáo viên mới
  void addTeacher() {
    print('\n===== THÊM GIÁO VIÊN MỚI =====');
    stdout.write('Nhập tên giáo viên: ');
    String name = stdin.readLineSync() ?? '';
    
    stdout.write('Nhập tuổi: ');
    int age = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    
    stdout.write('Nhập giới tính (Nam/Nữ): ');
    String gender = stdin.readLineSync() ?? '';
    
    stdout.write('Nhập môn học: ');
    String subject = stdin.readLineSync() ?? '';
    
    stdout.write('Nhập lương: ');
    double salary = double.tryParse(stdin.readLineSync() ?? '0') ?? 0.0;
    
    teachers.add(Teacher(nextTeacherId++, name, age, gender, subject, salary));
    print('Đã thêm giáo viên thành công!');
  }

  // Tạo lớp học mới
  void createClassroom() {
    print('\n===== TẠO LỚP HỌC MỚI =====');
    stdout.write('Nhập tên lớp học: ');
    String name = stdin.readLineSync() ?? '';
    
    classrooms.add(Classroom(nextClassroomId++, name));
    print('Đã tạo lớp học thành công!');
  }

  // Gán học sinh vào lớp học
  void assignStudentToClassroom() {
    if (students.isEmpty) {
      print('Không có học sinh nào trong hệ thống.');
      return;
    }
    
    if (classrooms.isEmpty) {
      print('Không có lớp học nào trong hệ thống.');
      return;
    }
    
    print('\n===== GÁN HỌC SINH VÀO LỚP HỌC =====');
    print('Danh sách học sinh:');
    for (int i = 0; i < students.length; i++) {
      print('${i + 1}. ${students[i].name} (ID: ${students[i].id})');
    }
    
    stdout.write('Chọn số thứ tự học sinh: ');
    int studentIndex = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    
    if (studentIndex < 1 || studentIndex > students.length) {
      print('Lựa chọn không hợp lệ!');
      return;
    }
    
    print('Danh sách lớp học:');
    for (int i = 0; i < classrooms.length; i++) {
      print('${i + 1}. ${classrooms[i].name} (ID: ${classrooms[i].id})');
    }
    
    stdout.write('Chọn số thứ tự lớp học: ');
    int classroomIndex = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    
    if (classroomIndex < 1 || classroomIndex > classrooms.length) {
      print('Lựa chọn không hợp lệ!');
      return;
    }
    
    classrooms[classroomIndex - 1].addStudent(students[studentIndex - 1]);
    print('Đã gán học sinh vào lớp học thành công!');
  }

  // Gán giáo viên vào lớp học
  void assignTeacherToClassroom() {
    if (teachers.isEmpty) {
      print('Không có giáo viên nào trong hệ thống.');
      return;
    }
    
    if (classrooms.isEmpty) {
      print('Không có lớp học nào trong hệ thống.');
      return;
    }
    
    print('\n===== GÁN GIÁO VIÊN VÀO LỚP HỌC =====');
    print('Danh sách giáo viên:');
    for (int i = 0; i < teachers.length; i++) {
      print('${i + 1}. ${teachers[i].name} (ID: ${teachers[i].id})');
    }
    
    stdout.write('Chọn số thứ tự giáo viên: ');
    int teacherIndex = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    
    if (teacherIndex < 1 || teacherIndex > teachers.length) {
      print('Lựa chọn không hợp lệ!');
      return;
    }
    
    print('Danh sách lớp học:');
    for (int i = 0; i < classrooms.length; i++) {
      print('${i + 1}. ${classrooms[i].name} (ID: ${classrooms[i].id})');
    }
    
    stdout.write('Chọn số thứ tự lớp học: ');
    int classroomIndex = int.tryParse(stdin.readLineSync() ?? '0') ?? 0;
    
    if (classroomIndex < 1 || classroomIndex > classrooms.length) {
      print('Lựa chọn không hợp lệ!');
      return;
    }
    
    classrooms[classroomIndex - 1].assignTeacher(teachers[teacherIndex - 1]);
    print('Đã gán giáo viên vào lớp học thành công!');
  }

  // Hiển thị danh sách học sinh
  void displayStudents() {
    if (students.isEmpty) {
      print('Không có học sinh nào trong hệ thống.');
      return;
    }
    
    print('\n===== DANH SÁCH HỌC SINH =====');
    for (var student in students) {
      student.displayInfo();
      print('------------------------');
    }
  }

  // Hiển thị danh sách giáo viên
  void displayTeachers() {
    if (teachers.isEmpty) {
      print('Không có giáo viên nào trong hệ thống.');
      return;
    }
    
    print('\n===== DANH SÁCH GIÁO VIÊN =====');
    for (var teacher in teachers) {
      teacher.displayInfo();
      print('------------------------');
    }
  }

  // Hiển thị danh sách lớp học
  void displayClassrooms() {
    if (classrooms.isEmpty) {
      print('Không có lớp học nào trong hệ thống.');
      return;
    }
    
    print('\n===== DANH SÁCH LỚP HỌC =====');
    for (var classroom in classrooms) {
      classroom.displayInfo();
      print('------------------------');
    }
  }

  // Tính điểm trung bình của tất cả học sinh
  void calculateAverageScore() {
    if (students.isEmpty) {
      print('Không có học sinh nào trong hệ thống.');
      return;
    }
    
    double total = 0;
    for (var student in students) {
      total += student.score;
    }
    
    print('\n===== ĐIỂM TRUNG BÌNH =====');
    print('Điểm trung bình của tất cả học sinh: ${(total / students.length).toStringAsFixed(2)}');
  }

  // Thêm dữ liệu mẫu
  void addSampleData() {
    // Thêm học sinh mẫu
    students.add(Student(nextStudentId++, 'Alice', 20, 'Nữ', '10A', 8.5));
    students.add(Student(nextStudentId++, 'Bob', 21, 'Nam', '10A', 7.0));
    students.add(Student(nextStudentId++, 'Charlie', 19, 'Nam', '10B', 9.0));
    
    // Thêm giáo viên mẫu
    teachers.add(Teacher(nextTeacherId++, 'Mr. Smith', 45, 'Nam', 'Toán', 50000.0));
    teachers.add(Teacher(nextTeacherId++, 'Ms. Johnson', 38, 'Nữ', 'Văn', 48000.0));
    
    // Tạo lớp học mẫu
    Classroom class10A = Classroom(nextClassroomId++, '10A');
    Classroom class10B = Classroom(nextClassroomId++, '10B');
    
    // Gán học sinh và giáo viên vào lớp
    class10A.addStudent(students[0]);
    class10A.addStudent(students[1]);
    class10A.assignTeacher(teachers[0]);
    
    class10B.addStudent(students[2]);
    class10B.assignTeacher(teachers[1]);
    
    classrooms.add(class10A);
    classrooms.add(class10B);
    
    print('Đã thêm dữ liệu mẫu thành công!');
  }

  // Hiển thị menu chính
  void showMenu() {
    while (true) {
      print('\n======= HỆ THỐNG QUẢN LÝ TRƯỜNG HỌC =======');
      print('1. Thêm học sinh mới');
      print('2. Thêm giáo viên mới');
      print('3. Tạo lớp học mới');
      print('4. Gán học sinh vào lớp học');
      print('5. Gán giáo viên vào lớp học');
      print('6. Hiển thị danh sách học sinh');
      print('7. Hiển thị danh sách giáo viên');
      print('8. Hiển thị danh sách lớp học');
      print('9. Tính điểm trung bình của học sinh');
      print('10. Thêm dữ liệu mẫu');
      print('0. Thoát');
      stdout.write('Chọn chức năng (0-10): ');
      
      int choice = int.tryParse(stdin.readLineSync() ?? '-1') ?? -1;
      
      switch (choice) {
        case 1:
          addStudent();
          break;
        case 2:
          addTeacher();
          break;
        case 3:
          createClassroom();
          break;
        case 4:
          assignStudentToClassroom();
          break;
        case 5:
          assignTeacherToClassroom();
          break;
        case 6:
          displayStudents();
          break;
        case 7:
          displayTeachers();
          break;
        case 8:
          displayClassrooms();
          break;
        case 9:
          calculateAverageScore();
          break;
        case 10:
          addSampleData();
          break;
        case 0:
          print('Cảm ơn đã sử dụng hệ thống quản lý trường học!');
          return;
        default:
          print('Lựa chọn không hợp lệ. Vui lòng thử lại.');
      }
    }
  }
}

void main() {
  SchoolManagementSystem system = SchoolManagementSystem();
  system.showMenu();
}