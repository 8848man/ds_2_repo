import './_index.dart';

abstract class ILoginRepository {
  Future<User> loginUser(String email, String password);
}
