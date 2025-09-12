import 'package:ds_ver2/features/sign_up/data/_index.dart';

class EmailVerificationRepositoryImpl implements EmailVerificationRepository {
  final ApiClient api;

  EmailVerificationRepositoryImpl(this.api);
  @override
  Future<void> sendVerificationEmail({required String email}) async {
    try {
      await api.post(
        'members/sign-up/email-verification',
        data: {'email': email},
      );
    } catch (e) {
      print('error occured! e is $e');
    }
  }

  @override
  Future<bool> verifyCode(
      {required String email, required String verificationCode}) async {
    try {
      final res = await api.get(
        'members/sign-up/email-verification',
        query: {'email': email, 'verificationCode': verificationCode},
      );

      return res.data['result'] == true;
    } catch (e) {
      print('error occured! e is $e');
      rethrow;
    }
  }
}
