import 'package:flutter/material.dart';
import 'package:drawer/config/theme/app_colors.dart';
import 'package:drawer/core/widget_keys/widget_keys.dart';

showNoInternet() {
  if (rootNavKey.currentContext != null) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      showDialog(
        context: rootNavKey.currentContext!,
        builder: (context) => const NoInternetDialog(),
      );
    });
  }
}

class NoInternetDialog extends StatelessWidget {
  const NoInternetDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.only(
          left: 20,
          right: 20,
          top: 50,
          bottom: 28,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.warning_rounded),
            Padding(
              padding: const EdgeInsets.only(top: 40, bottom: 6),
              child: Text(
                'No internet',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: AppColors.black,
                ),
              ),
            ),
            Text(
              'Check your internet connection, and try again!',
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: AppColors.black2,
              ),
            ),
            const SizedBox(height: 30),
            // KButtonIcon(
            //   title: 'Täzeden synanyş',
            //   onTap: () {},
            // ),
          ],
        ),
      ),
    );
  }
}
