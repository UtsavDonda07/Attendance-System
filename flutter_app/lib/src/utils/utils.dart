import 'package:flutter/material.dart';


@immutable
class Utils {
  const Utils._();

  static void showMessageDialog(
    BuildContext context, {
    String title = "",
    required String message,
    bool dismissible = false,
    Function? onTap,
    Function? backButtonPressed,
  }) {
    AlertDialog(
      title: Text(title),
      content: Text(message),
    );
    showDialog(
        barrierDismissible: dismissible,
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: title.isNotEmpty ? Text(title) : null,
            content: Text(message),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                  child: Text("Ok"),
              )
            ],
          );
        });
  }
}
