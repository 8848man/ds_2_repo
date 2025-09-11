abstract class EmailVerificationRepository {
  Future<void> sendVerificationEmail({required String email}) async {}
  Future<bool> verifyCode(
      {required String email, required String verificationCode}) async {
    return false;
  }
}
