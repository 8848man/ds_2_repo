import '../_index.dart';

class Classroom {
  final int year; // 연도
  final int term; // 학기
  final int grade; // 학년
  final int classNum; //반
  final int wholeStudentsNum; // 전체 학생 수
  final String name; // 반 이름
  final TeacherType teacherType; // 선생님 타입
  final List<Student> students; // 학생 리스트

  Classroom({
    required this.year,
    required this.term,
    required this.grade,
    required this.classNum,
    required this.wholeStudentsNum,
    required this.name,
    required this.teacherType,
    required this.students,
  });
}
