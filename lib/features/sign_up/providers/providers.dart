import 'package:ds_ver2/app/common/build_packages.dart';
import 'package:ds_ver2/app/common/packages.dart';
import 'package:ds_ver2/core/network/public.dart';
import 'package:ds_ver2/features/sign_up/data/public.dart';
import 'package:ds_ver2/features/sign_up/domain/public.dart';

part 'providers.g.dart';

@riverpod
SignUpRepository signUpRepository(Ref ref) {
  final ApiClient api = ref.watch(apiClientProvider);
  return SignUpRepositoryImpl(api);
}

@riverpod
SignUpUsecase signUpUsecase(Ref ref) {
  final SignUpRepository repository = ref.watch(signUpRepositoryProvider);
  return SignUpUsecaseImpl(repository);
}

@riverpod
EmailVerificationRepository emailVerificationRepository(Ref ref) {
  final ApiClient api = ref.watch(apiClientProvider);
  return EmailVerificationRepositoryImpl(api);
}

@riverpod
SendEmailVerificationUsecase sendEmailVerificationUsecase(Ref ref) {
  final EmailVerificationRepository repository =
      ref.read(emailVerificationRepositoryProvider);
  return SendEmailVerificationUsecaseImpl(repository);
}

@riverpod
VerifyCodeUsecase verifyCodeUsecase(Ref ref) {
  final EmailVerificationRepository repository =
      ref.read(emailVerificationRepositoryProvider);
  return VerifyCodeUsecaseImpl(repository);
}

// screen 탭 관리 프로바이더
final signUpTabProvider = StateProvider<int>((ref) => 0); // 초기 탭 0번