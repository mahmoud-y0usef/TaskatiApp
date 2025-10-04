import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskati/core/providers/theme_provider.dart';
import 'package:taskati/core/theme/app_theme.dart';
import 'package:taskati/features/splash/ui/splash_screen.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Taskati',
          theme: AppTheme.lightTheme,
          darkTheme: AppTheme.darkTheme,
          themeMode: themeProvider.themeMode,
          home: const SplashScreen(),
        );
      },
    );
  }
}
