import '../_index.dart';

class SignUpScreen extends ConsumerStatefulWidget {
  const SignUpScreen({super.key});

  @override
  ConsumerState<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends ConsumerState<SignUpScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    // initial tab setting
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ref.read(signUpTabProvider.notifier).state = 0;
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    // provider 변경 감지해서 controller animate
    ref.listen<int>(signUpTabProvider, (prev, next) {
      if (prev != next) {
        _tabController.animateTo(next); // ← 부드러운 전환
      }
    });

    return Column(
      children: [
        IgnorePointer(
          ignoring: true,
          child: TabBar(
            controller: _tabController,
            tabs: const [
              Tab(text: "이메일 인증"),
              Tab(text: "정보 입력"),
            ],
          ),
        ),
        Expanded(
          child: TabBarView(
            controller: _tabController,
            children: const [
              VerifyEmail(),
              RegisterMember(),
            ],
          ),
        ),
      ],
    );
  }
}
