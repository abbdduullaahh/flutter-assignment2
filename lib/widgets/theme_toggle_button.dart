import 'package:flutter/material.dart';

class ThemeToggleButton extends StatelessWidget {
  final ValueChanged<Brightness> onToggleTheme;

  const ThemeToggleButton({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final brightness = Theme.of(context).brightness;
    return IconButton(
      tooltip: 'Switch theme',
      onPressed: () => onToggleTheme(brightness),
      icon: Icon(
        brightness == Brightness.dark ? Icons.light_mode : Icons.dark_mode,
      ),
    );
  }
}
