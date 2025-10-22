import 'package:flutter/material.dart';
import 'package:drawer/core/widget_keys/widget_keys.dart';

enum SnackBarType { initial, warning, danger }

final Map<SnackBarType, Color> _colors = {
  SnackBarType.initial: Colors.black,
  SnackBarType.warning: Colors.orange,
  SnackBarType.danger: Colors.red,
};

showSnackbar(String message, {SnackBarType type = SnackBarType.initial}) {
  if (messengerKey.currentState != null) {
    messengerKey.currentState!.showSnackBar(
      SnackBar(
        backgroundColor: _colors[type],
        content: Text(
          message,
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 15, color: Colors.white),
        ),
      ),
    );
  }
}
