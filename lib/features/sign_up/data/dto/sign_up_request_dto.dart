import '../_index.dart';

part 'sign_up_request_dto.freezed.dart';
part 'sign_up_request_dto.g.dart';

@freezed
class SignUpRequestDto with _$SignUpRequestDto {
  const factory SignUpRequestDto({
    required String name,
    required String email,
    required String password,
    required String verificationCode,
    required String schoolName,
  }) = _SignUpRequestDto;

  factory SignUpRequestDto.fromJson(Map<String, dynamic> json) =>
      _$SignUpRequestDtoFromJson(json);
}

extension SignUpRequestDtoMapper on SignUpUser {
  SignUpRequestDto toDto() => SignUpRequestDto(
        name: name,
        email: email,
        password: password,
        verificationCode: verificationCode,
        schoolName: schoolName,
      );
}
