import 'package:flutter/material.dart';

import '../widgets/theme_toggle_button.dart';

class ProfileScreen extends StatelessWidget {
  final ValueChanged<Brightness> onToggleTheme;

  const ProfileScreen({super.key, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        actions: [ThemeToggleButton(onToggleTheme: onToggleTheme)],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 500),
              child: Container(
                margin: const EdgeInsets.all(16),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: colors.surfaceContainerLow,
                  border: Border.all(color: colors.outlineVariant),
                  borderRadius: BorderRadius.circular(20),
                  boxShadow: [
                    BoxShadow(
                      color: colors.shadow.withValues(alpha: 0.2),
                      blurRadius: 12,
                      offset: const Offset(0, 4),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    Stack(
                      children: [
                        const CircleAvatar(
                          radius: 60,
                          backgroundImage: AssetImage('assets/images/avatar.png'),
                        ),
                        Positioned(
                          right: 0,
                          bottom: 0,
                          child: CircleAvatar(
                            radius: 18,
                            backgroundColor: colors.primary,
                            child: Icon(Icons.school, size: 20, color: colors.onPrimary),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    Text('Abdullah Mubarak', style: text.headlineMedium, textAlign: TextAlign.center),
                    Text('Computer Science Student', style: text.bodyLarge, textAlign: TextAlign.center),
                    const Divider(height: 32),
                    const ContactRow(icon: Icons.email, value: 'your.email@example.com'),
                    const ContactRow(icon: Icons.phone, value: '+966 5X XXX XXXX'),
                    const ContactRow(icon: Icons.location_on, value: 'Najran, Saudi Arabia'),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ContactRow extends StatelessWidget {
  final IconData icon;
  final String value;

  const ContactRow({super.key, required this.icon, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 12),
          // Expanded gives the text the remaining width of the Row, so a long
          // value wraps to a new line instead of overflowing on narrow screens.
          Expanded(
            child: Text(value, style: Theme.of(context).textTheme.bodyLarge),
          ),
        ],
      ),
    );
  }
}
