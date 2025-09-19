import '../_index.dart';

abstract class ClassroomRepository {
  Future<void> generateClassroom(Classroom data);
  Future<void> joinClassroom(String inviteCode);
}
