import '../_index.dart';

Widget DSButton({
  VoidCallback? onPressed,
  required Widget child,
  bool isLoading = false,
  double width = 120,
  double height = 50,
}) {
  return SizedBox(
    width: width,
    height: height,
    child: ElevatedButton(
      onPressed: onPressed,
      child: Center(
        child: _loginButtonContents(
          isLoading: isLoading,
          child: child,
        ),
      ),
    ),
  );
}

Widget _loginButtonContents({required Widget child, required bool isLoading}) {
  if (isLoading) {
    return CircularProgressIndicator();
  }

  return child;
}
