import 'package:flutter/material.dart';
import 'package:app_settings/app_settings.dart';
import '../services/connectivity_service.dart';

class NoInternetDialog extends StatelessWidget {
  const NoInternetDialog({super.key});

  static bool isShowing = false;

  static void show(BuildContext context) {
    if (isShowing) return;
    isShowing = true;
    showDialog(
      context: context,
      barrierDismissible: false,
      useRootNavigator: true,
      builder: (context) => const NoInternetDialog(),
    ).then((_) => isShowing = false);
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: const Row(
          children: [
            Icon(Icons.wifi_off_rounded, color: Colors.redAccent),
            SizedBox(width: 12),
            Text("No Internet"),
          ],
        ),
        content: const Text(
          "Oops! You’re offline. Please turn on your internet to continue learning.",
          style: TextStyle(fontSize: 16),
        ),
        actionsPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        actions: [
          TextButton(
            onPressed: () => AppSettings.openAppSettings(type: AppSettingsType.wireless),
            child: const Text("SETTINGS"),
          ),
          ElevatedButton(
            onPressed: () async {
              final hasInternet = await ConnectivityService().hasInternet();
              if (hasInternet && context.mounted) {
                Navigator.of(context, rootNavigator: true).pop();
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).primaryColor,
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            child: const Text("TRY AGAIN"),
          ),
        ],
      ),
    );
  }
}
