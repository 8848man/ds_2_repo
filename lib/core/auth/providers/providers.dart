import 'package:ds_ver2/app/common/packages.dart';
import 'package:ds_ver2/app/common/build_packages.dart';

import 'package:ds_ver2/core/auth/data/public.dart';
import 'package:ds_ver2/core/auth/domain/public.dart';
import 'package:ds_ver2/core/auth/presentation/public.dart';

import 'package:ds_ver2/core/network/public.dart';
import 'package:ds_ver2/core/user/public.dart';

part 'providers.g.dart';

/// Repository
@riverpod
IAuthRepository authRepository(Ref ref) =>
    AuthRepositoryImpl(ref.watch(apiClientProvider));

/// 읽기 전용 파생 Provider (다른 feature에서 import해 사용)
@riverpod
User? currentUser(Ref ref) {
  final state = ref.watch(authControllerProvider);
  return switch (state) {
    AuthAuthed(:final user) => user,
    _ => null,
  };
}

// final dioProvider = Provider((ref) => defaultDio);
// final apiClientProvider =
//     Provider<ApiClient>((ref) => DioApiClient(ref.read(dioProvider)));

// // Repository
// final authRepositoryProvider = Provider<AuthRepository>(
//     (ref) => AuthRepositoryImpl(ref.read(apiClientProvider)));

// // Controller(StateNotifier)
// final authControllerProvider =
//     StateNotifierProvider<AuthController, AuthState>((ref) {
//   return AuthController(ref, ref.read(authRepositoryProvider));
// });

// final currentUserProvider = Provider<User?>((ref) {
//   final state = ref.watch(authControllerProvider);
//   return switch (state) { AuthAuthed(:final user) => user, _ => null };
// });
