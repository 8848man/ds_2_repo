import '../_index.dart';

class SendEmailVerificationUsecaseImpl implements SendEmailVerificationUsecase {
  final EmailVerificationRepository repository;

  SendEmailVerificationUsecaseImpl(this.repository);
  @override
  Future<void> exicute(String email) async {
    await repository.sendVerificationEmail(email: email);
  }
}
