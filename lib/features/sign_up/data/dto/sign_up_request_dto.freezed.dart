// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'sign_up_request_dto.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

T _$identity<T>(T value) => value;

final _privateConstructorUsedError = UnsupportedError(
    'It seems like you constructed your class using `MyClass._()`. This constructor is only meant to be used by freezed and you are not supposed to need it nor use it.\nPlease check the documentation here for more information: https://github.com/rrousselGit/freezed#adding-getters-and-methods-to-our-models');

SignUpRequestDto _$SignUpRequestDtoFromJson(Map<String, dynamic> json) {
  return _SignUpRequestDto.fromJson(json);
}

/// @nodoc
mixin _$SignUpRequestDto {
  String get name => throw _privateConstructorUsedError;
  String get email => throw _privateConstructorUsedError;
  String get password => throw _privateConstructorUsedError;
  String get verificationCode => throw _privateConstructorUsedError;
  String get schoolName => throw _privateConstructorUsedError;

  /// Serializes this SignUpRequestDto to a JSON map.
  Map<String, dynamic> toJson() => throw _privateConstructorUsedError;

  /// Create a copy of SignUpRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  $SignUpRequestDtoCopyWith<SignUpRequestDto> get copyWith =>
      throw _privateConstructorUsedError;
}

/// @nodoc
abstract class $SignUpRequestDtoCopyWith<$Res> {
  factory $SignUpRequestDtoCopyWith(
          SignUpRequestDto value, $Res Function(SignUpRequestDto) then) =
      _$SignUpRequestDtoCopyWithImpl<$Res, SignUpRequestDto>;
  @useResult
  $Res call(
      {String name,
      String email,
      String password,
      String verificationCode,
      String schoolName});
}

/// @nodoc
class _$SignUpRequestDtoCopyWithImpl<$Res, $Val extends SignUpRequestDto>
    implements $SignUpRequestDtoCopyWith<$Res> {
  _$SignUpRequestDtoCopyWithImpl(this._value, this._then);

  // ignore: unused_field
  final $Val _value;
  // ignore: unused_field
  final $Res Function($Val) _then;

  /// Create a copy of SignUpRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? email = null,
    Object? password = null,
    Object? verificationCode = null,
    Object? schoolName = null,
  }) {
    return _then(_value.copyWith(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      verificationCode: null == verificationCode
          ? _value.verificationCode
          : verificationCode // ignore: cast_nullable_to_non_nullable
              as String,
      schoolName: null == schoolName
          ? _value.schoolName
          : schoolName // ignore: cast_nullable_to_non_nullable
              as String,
    ) as $Val);
  }
}

/// @nodoc
abstract class _$$SignUpRequestDtoImplCopyWith<$Res>
    implements $SignUpRequestDtoCopyWith<$Res> {
  factory _$$SignUpRequestDtoImplCopyWith(_$SignUpRequestDtoImpl value,
          $Res Function(_$SignUpRequestDtoImpl) then) =
      __$$SignUpRequestDtoImplCopyWithImpl<$Res>;
  @override
  @useResult
  $Res call(
      {String name,
      String email,
      String password,
      String verificationCode,
      String schoolName});
}

/// @nodoc
class __$$SignUpRequestDtoImplCopyWithImpl<$Res>
    extends _$SignUpRequestDtoCopyWithImpl<$Res, _$SignUpRequestDtoImpl>
    implements _$$SignUpRequestDtoImplCopyWith<$Res> {
  __$$SignUpRequestDtoImplCopyWithImpl(_$SignUpRequestDtoImpl _value,
      $Res Function(_$SignUpRequestDtoImpl) _then)
      : super(_value, _then);

  /// Create a copy of SignUpRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @pragma('vm:prefer-inline')
  @override
  $Res call({
    Object? name = null,
    Object? email = null,
    Object? password = null,
    Object? verificationCode = null,
    Object? schoolName = null,
  }) {
    return _then(_$SignUpRequestDtoImpl(
      name: null == name
          ? _value.name
          : name // ignore: cast_nullable_to_non_nullable
              as String,
      email: null == email
          ? _value.email
          : email // ignore: cast_nullable_to_non_nullable
              as String,
      password: null == password
          ? _value.password
          : password // ignore: cast_nullable_to_non_nullable
              as String,
      verificationCode: null == verificationCode
          ? _value.verificationCode
          : verificationCode // ignore: cast_nullable_to_non_nullable
              as String,
      schoolName: null == schoolName
          ? _value.schoolName
          : schoolName // ignore: cast_nullable_to_non_nullable
              as String,
    ));
  }
}

/// @nodoc
@JsonSerializable()
class _$SignUpRequestDtoImpl implements _SignUpRequestDto {
  const _$SignUpRequestDtoImpl(
      {required this.name,
      required this.email,
      required this.password,
      required this.verificationCode,
      required this.schoolName});

  factory _$SignUpRequestDtoImpl.fromJson(Map<String, dynamic> json) =>
      _$$SignUpRequestDtoImplFromJson(json);

  @override
  final String name;
  @override
  final String email;
  @override
  final String password;
  @override
  final String verificationCode;
  @override
  final String schoolName;

  @override
  String toString() {
    return 'SignUpRequestDto(name: $name, email: $email, password: $password, verificationCode: $verificationCode, schoolName: $schoolName)';
  }

  @override
  bool operator ==(Object other) {
    return identical(this, other) ||
        (other.runtimeType == runtimeType &&
            other is _$SignUpRequestDtoImpl &&
            (identical(other.name, name) || other.name == name) &&
            (identical(other.email, email) || other.email == email) &&
            (identical(other.password, password) ||
                other.password == password) &&
            (identical(other.verificationCode, verificationCode) ||
                other.verificationCode == verificationCode) &&
            (identical(other.schoolName, schoolName) ||
                other.schoolName == schoolName));
  }

  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  int get hashCode => Object.hash(
      runtimeType, name, email, password, verificationCode, schoolName);

  /// Create a copy of SignUpRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @JsonKey(includeFromJson: false, includeToJson: false)
  @override
  @pragma('vm:prefer-inline')
  _$$SignUpRequestDtoImplCopyWith<_$SignUpRequestDtoImpl> get copyWith =>
      __$$SignUpRequestDtoImplCopyWithImpl<_$SignUpRequestDtoImpl>(
          this, _$identity);

  @override
  Map<String, dynamic> toJson() {
    return _$$SignUpRequestDtoImplToJson(
      this,
    );
  }
}

abstract class _SignUpRequestDto implements SignUpRequestDto {
  const factory _SignUpRequestDto(
      {required final String name,
      required final String email,
      required final String password,
      required final String verificationCode,
      required final String schoolName}) = _$SignUpRequestDtoImpl;

  factory _SignUpRequestDto.fromJson(Map<String, dynamic> json) =
      _$SignUpRequestDtoImpl.fromJson;

  @override
  String get name;
  @override
  String get email;
  @override
  String get password;
  @override
  String get verificationCode;
  @override
  String get schoolName;

  /// Create a copy of SignUpRequestDto
  /// with the given fields replaced by the non-null parameter values.
  @override
  @JsonKey(includeFromJson: false, includeToJson: false)
  _$$SignUpRequestDtoImplCopyWith<_$SignUpRequestDtoImpl> get copyWith =>
      throw _privateConstructorUsedError;
}
