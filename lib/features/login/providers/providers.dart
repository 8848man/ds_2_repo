import 'package:ds_ver2/app/common/packages.dart';
import 'package:ds_ver2/app/common/build_packages.dart';

import 'package:ds_ver2/core/auth/providers/providers.dart';

import 'package:ds_ver2/features/login/data/public.dart';
import 'package:ds_ver2/features/login/domain/public.dart';
part 'providers.g.dart';

/// LoginRepository
@riverpod
LoginRepository loginRepository(Ref ref) =>
    LoginRepository(authRepository: ref.watch(authRepositoryProvider));

/// LoginUseCase
@riverpod
LoginUseCase loginUseCase(Ref ref) =>
    LoginUseCaseImpl(loginRepository: ref.watch(loginRepositoryProvider));
