import 'package:flutter/material.dart';
import 'pages/splash/splash_app.dart';
import 'theme/custom-themes.dart';
import 'data/notifier.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: isUsingDarkTheme,
      builder: (context, isDark, _) {
        return MaterialApp(
          title: 'Flutter Demo App',
          theme: lightTheme,
          darkTheme: darkTheme,
          themeMode: isDark ? ThemeMode.dark : ThemeMode.light,
          home: const SplashScreen(),
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}
