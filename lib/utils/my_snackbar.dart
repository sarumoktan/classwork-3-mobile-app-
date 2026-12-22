import 'package:material_ui/material_ui.dart';

void showMySnackBar(BuildContext context, String message, {Color? color}) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: color ?? Colors.indigo,
        behavior: SnackBarBehavior.floating,
      ),
    );
}