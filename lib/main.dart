import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:drawer/config/theme/themes.dart';
import 'package:drawer/core/router/router.dart';
import 'package:drawer/core/widget_keys/widget_keys.dart';
import 'package:drawer/injection_container.dart';
import 'package:drawer/providers/app_provider.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  AppProvider appProvider = AppProvider();

  @override
  void initState() {
    getIt.registerSingleton(appProvider);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: appProvider,
      builder: (context, _) {
        return MaterialApp.router(
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: appProvider.themeMode,
          routerConfig: goRouter,
          scaffoldMessengerKey: messengerKey,
        );
      },
    );
  }
}
