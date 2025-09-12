import '../_index.dart';

class SignUpUsecaseImpl implements SignUpUsecase {
  final SignUpRepository repository;

  SignUpUsecaseImpl(this.repository);

  Future<void> exicute(SignUpUser user) async {
    await repository.signUp(user);
  }
}
