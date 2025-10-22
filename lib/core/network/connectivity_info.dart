import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:drawer/common/dialogs/no_internet_dialog.dart';
import 'package:drawer/core/widget_keys/widget_keys.dart';

class ConnectivityInfo {
  Connectivity connectivity = Connectivity();

  Future<bool> isConnected({showMessage = true}) async {
    final result = await connectivity.checkConnectivity();

    if (!result.contains(ConnectivityResult.none)) {
      return true;
    }
    return false;
  }

  init() {
    try {
      connectivity.onConnectivityChanged.listen((event) {
        if (!event.contains(ConnectivityResult.none)) {
          hideDialog();
        }
      });
    } catch (e) {
      debugPrint(e.toString());
    }
  }

  showNoInternetDialog() {
    if (!(noInternetKey.currentContext?.mounted ?? false)) {
      // if (splashScreenKey.currentContext?.mounted ?? false) {
      //   return;
      // }
      showDialog(
        context: rootNavKey.currentContext!,
        builder: (context) => NoInternetDialog(key: noInternetKey),
      );
    }
  }

  hideDialog() {
    if (noInternetKey.currentContext?.mounted ?? false) {
      noInternetKey.currentContext!.pop();
    }
  }
}
