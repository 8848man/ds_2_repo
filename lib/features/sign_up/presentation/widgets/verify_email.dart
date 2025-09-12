import '../_index.dart';

class VerifyEmail extends ConsumerStatefulWidget {
  const VerifyEmail({super.key});

  @override
  ConsumerState<VerifyEmail> createState() => _VerifyEmailState();
}

class _VerifyEmailState extends ConsumerState<VerifyEmail> {
  final TextEditingController emailController = TextEditingController();
  final TextEditingController vCodeController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  @override
  void dispose() {
    emailController.dispose();
    vCodeController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final VerifyEmailState state = ref.watch(verifyEmailControllerProvider);
    final VerifyEmailController notifier =
        ref.read(verifyEmailControllerProvider.notifier);
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Expanded(
                child: DSTextField(
                  controller: emailController,
                  labelText: '이메일',
                  errorText:
                      state.emailErrTxt.isNotEmpty ? state.emailErrTxt : null,
                ),
              ),
              DSButton(
                isLoading: state.isSendVCodeLoading,
                onPressed: () =>
                    notifier.sendVerificationCode(emailController.text),
                child: Text("이메일으로 코드 받기"),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: DSTextField(
                  controller: vCodeController,
                  labelText: '확인 코드',
                  errorText:
                      state.vCodeErrTxt.isNotEmpty ? state.vCodeErrTxt : null,
                ),
              ),
              DSButton(
                isLoading: state.isVerifyLoading,
                onPressed: () => notifier.verifyCode(
                    emailController.text, vCodeController.text),
                child: Text("확인하기"),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
