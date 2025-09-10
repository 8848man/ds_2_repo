import '_index.dart';

class LoginRepository implements ILoginRepository {
  final IAuthRepository authRepository;

  LoginRepository({required this.authRepository});

  Future<User> loginUser(String email, String password) {
    return authRepository.login(id: email, password: password);
  }
}
