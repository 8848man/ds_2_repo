import '../_index.dart';

class SignUpRepositoryImpl implements SignUpRepository {
  final ApiClient api;

  SignUpRepositoryImpl(this.api);
  @override
  Future<void> signUp(SignUpUser user) async {
    try {
      final SignUpRequestDto dto = user.toDto();

      await api.post(
        '/members/accounts/sign-up',
        data: dto.toJson(),
      );
    } catch (e) {
      print('error occured! e is $e');
    }
  }
}
