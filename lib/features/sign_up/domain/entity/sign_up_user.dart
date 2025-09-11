import '../_index.dart';

part 'sign_up_user.freezed.dart';

@freezed
class SignUpUser with _$SignUpUser {
  const factory SignUpUser({
    required String name,
    required String email,
    required String password,
    required String verificationCode,
    required String schoolName,
  }) = _SignUpUser;
}
