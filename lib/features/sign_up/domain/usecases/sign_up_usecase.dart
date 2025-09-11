import 'package:ds_ver2/features/sign_up/domain/public.dart';

abstract class SignUpUsecase {
  Future<void> exicute(SignUpUser user) async {}
}
