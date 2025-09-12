abstract class EmailVerificationRepository {
  Future<void> sendVerificationEmail({required String email});
  Future<bool> verifyCode(
      {required String email, required String verificationCode});
}
