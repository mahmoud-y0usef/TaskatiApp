import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:taskati/core/providers/theme_provider.dart';

class QuickThemeToggle extends StatelessWidget {
  final double size;
  final bool showText;
  
  const QuickThemeToggle({
    super.key,
    this.size = 24,
    this.showText = false,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<ThemeProvider>(
      builder: (context, themeProvider, child) {
        return InkWell(
          onTap: () => themeProvider.toggleTheme(),
          borderRadius: BorderRadius.circular(8),
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: showText 
                ? Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        themeProvider.isDarkMode 
                            ? Icons.light_mode 
                            : Icons.dark_mode,
                        size: size,
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        themeProvider.isDarkMode ? 'Light' : 'Dark',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  )
                : Icon(
                    themeProvider.isDarkMode 
                        ? Icons.light_mode 
                        : Icons.dark_mode,
                    size: size,
                    color: Theme.of(context).colorScheme.primary,
                  ),
          ),
        );
      },
    );
  }
}