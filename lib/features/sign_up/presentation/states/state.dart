import '../_index.dart';
part 'state.freezed.dart';

@freezed
class VerifyEmailState with _$VerifyEmailState {
  const factory VerifyEmailState({
    @Default(false) bool isSendVCodeLoading,
    @Default(false) bool isSendVCodeError,
    @Default(false) bool isVerifyLoading,
    @Default(false) bool isVerifyError,
    @Default('') String emailErrTxt,
    @Default('') String vCodeErrTxt,
  }) = _VerifyEmailState;
}
