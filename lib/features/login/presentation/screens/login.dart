import '../_index.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({super.key});
  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  final id = TextEditingController();
  final pw = TextEditingController();

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    id.dispose();
    pw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final LoginState state = ref.watch(loginPageControllerProvider);
    final LoginPageController notifier =
        ref.read(loginPageControllerProvider.notifier);

    // 로그인 되어있을경우 대쉬보드로 리디랙트
    ref.listen<AuthState>(authControllerProvider, (prev, next) {
      if (next is AuthAuthed) {
        if (mounted) context.goNamed(RouterPath.dashboard.name);
      }
    });
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TextField(
            controller: id,
            decoration: InputDecoration(
              labelText: 'email',
              errorText: state.idErrTxt.isNotEmpty
                  ? state.idErrTxt
                  : null, // 에러가 있으면 표시
            ),
          ),
          const SizedBox(height: 8),
          TextField(
            controller: pw,
            decoration: InputDecoration(
              labelText: 'password',
              errorText: state.pwdErrTxt.isNotEmpty
                  ? state.pwdErrTxt
                  : null, // 에러가 있으면 표시
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () {
              notifier.login(id: id.text, pw: pw.text);
            },
            child: Center(child: loginButtonContents(state)),
          ),
          ElevatedButton(
            onPressed: () {
              print('test001');
              ref.read(appRouterProvider).goNamed(RouterPath.signUp.name);
            },
            child: Center(child: Text('회원가입!')),
          ),
        ],
      ),
    );
  }

  Widget loginButtonContents(LoginState state) {
    if (state.isLoading) return CircularProgressIndicator();
    return Text('로그인!');
  }
}
