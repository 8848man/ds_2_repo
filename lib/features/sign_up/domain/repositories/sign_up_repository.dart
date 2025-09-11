import '../_index.dart';

abstract class SignUpRepository {
  Future<void> signUp(SignUpUser user) async {}
}
