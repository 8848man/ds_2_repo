import '../_index.dart';
part 'state.freezed.dart';

@freezed
class LoginState with _$LoginState {
  const factory LoginState({
    required bool isLoading,
    required bool isError,
    @Default('') String idErrTxt,
    @Default('') String pwdErrTxt,
  }) = _LoginState;
}
