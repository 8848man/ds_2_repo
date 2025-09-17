
// import '../_index.dart';

// part 'sign_up_controller.g.dart';

// @riverpod
// class SignUpController extends _$SignUpController {
//   late final SignUpUsecase _signUpUsecase;

//   @override
//   AsyncValue<SignUpTabState> build() {
//     _signUpUsecase = ref.read(signUpUsecaseProvider);
//     return const AsyncValue.data(null); // 초기 상태
//   }

//   Future<void> signUp(SignUpUser user) async {
//     state = const AsyncValue.loading();
//     try {
//       await _signUpUsecase.exicute(user);
//       state = const AsyncValue.data(null);
//     } catch (e, st) {
//       state = AsyncValue.error(e, st);
//     }
//   }
// }
