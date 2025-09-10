import './_index.dart';

abstract class LoginUseCase {
  Future<User> execute(String email, String password);
}
