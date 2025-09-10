import '_index.dart';

// login/domain/login_use_case_impl.dart
class LoginUseCaseImpl implements LoginUseCase {
  final ILoginRepository loginRepository; // LoginRepository를 호출

  LoginUseCaseImpl({required this.loginRepository});

  @override
  Future<User> execute(String email, String password) async {
    final User userData = await loginRepository.loginUser(email, password);
    return userData;
  }
}
