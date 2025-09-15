import '../_index.dart';

part 'view_model.g.dart';

@riverpod
class LoginPageController extends _$LoginPageController {
  @override
  LoginState build() {
    return LoginState(isError: false, isLoading: false);
  }

  Future<void> login({required String id, required String pw}) async {
    try {
      state = state.copyWith(isLoading: true);
      final LoginUseCase loginUseCase = ref.read(loginUseCaseProvider);

      final User user = await loginUseCase.execute(id, pw);

      final authController = ref.read(authControllerProvider.notifier);
      await authController.setUser(user);
      ref.read(appRouterProvider).goNamed(RouterPath.dashboard.name);
    } catch (e) {
      print('error is $e');
      state =
          state.copyWith(idErrTxt: EMAIL_ERROR_TEXT, pwdErrTxt: PWD_ERROR_TEXT);
      showSnackBar(ref, '로그인 실패!');
    } finally {
      state = state.copyWith(isLoading: false);
    }
  }

  Future<void> testLogin({required String id, required String pw}) async {
    state = state.copyWith(isLoading: true);
    await Future.delayed(Duration(seconds: 2));
    state = state.copyWith(isLoading: false);
  }
}
