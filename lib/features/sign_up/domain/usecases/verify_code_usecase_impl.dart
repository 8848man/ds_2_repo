import '../_index.dart';

class VerifyCodeUsecaseImpl implements VerifyCodeUsecase {
  final EmailVerificationRepository repository;

  VerifyCodeUsecaseImpl(this.repository);
  Future<bool> exicute({required String email, required String code}) async {
    return await repository.verifyCode(email: email, verificationCode: code);
  }
}
