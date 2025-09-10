import '../_index.dart';

abstract class IAuthRepository {
  Future<User> login({required String id, required String password});
  Future<void> logout();
}
