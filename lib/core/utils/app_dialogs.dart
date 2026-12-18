import 'package:flutter/material.dart';

// loading dialog
void showLoadingDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (context) => const AlertDialog(
      backgroundColor: Colors.transparent,
      content: Center(child: CircularProgressIndicator()),
    ),
  );
}

// error dialog
void showErrorDialog(BuildContext context, String message) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      content: Text(
        message,
        textAlign: TextAlign.center,
        textDirection: TextDirection.ltr,
      ),
    ),
  );
}
