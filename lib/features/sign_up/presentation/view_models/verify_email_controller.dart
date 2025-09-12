import '../_index.dart';
part 'verify_email_controller.g.dart';

@riverpod
class VerifyEmailController extends _$VerifyEmailController {
  @override
  VerifyEmailState build() {
    return VerifyEmailState();
  }

  Future<void> sendVerificationCode(String email) async {
    state = state.copyWith(isSendVCodeLoading: true);
    print('test001');
    try {
      await ref.read(sendEmailVerificationUsecaseProvider).exicute(email);
    } catch (e) {
      print('error occurd when send verification code! $e');
    } finally {
      state = state.copyWith(isSendVCodeLoading: false);
    }
  }

  Future<void> verifyCode(String email, String code) async {
    state = state.copyWith(isSendVCodeLoading: true);
    try {
      final bool result = await ref
          .read(verifyCodeUsecaseProvider)
          .exicute(email: email, code: code);

      // verify true일 경우, 두번째 탭으로 이동
      if (result) {
        ref.read(signUpTabProvider.notifier).update((state) => 1);
      }

      // 테스트 라우팅
      // ref.read(signUpTabProvider.notifier).update((state) => 1);
    } catch (e) {
      print('error occurd when send verification code! $e');
    } finally {
      state = state.copyWith(isSendVCodeLoading: false);
    }
  }
}
