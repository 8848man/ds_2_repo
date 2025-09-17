import '../_index.dart';

TextField DSTextField({
  TextEditingController? controller,
  String? labelText,
  String? errorText,
  double width = double.infinity,
  double height = 80,
}) {
  return TextField(
    controller: controller,
    decoration: InputDecoration(labelText: labelText, errorText: errorText),
  );
}
