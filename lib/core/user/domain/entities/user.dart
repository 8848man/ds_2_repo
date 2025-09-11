import 'package:ds_ver2/app/common/build_packages.dart';

part 'user.freezed.dart';

@freezed
class User with _$User {
  const factory User({
    required String id,
    required String name,
    required String email,
    required String schoolName,
  }) = _User;
}
