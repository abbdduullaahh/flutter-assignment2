import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../widgets/theme_toggle_button.dart';

class RegistrationScreen extends StatefulWidget {
  final ValueChanged<Brightness> onToggleTheme;

  const RegistrationScreen({super.key, required this.onToggleTheme});

  @override
  State<RegistrationScreen> createState() => _RegistrationScreenState();
}

class _RegistrationScreenState extends State<RegistrationScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _ageController = TextEditingController();

  bool _showPassword = false;
  bool _hasTriedSubmit = false;
  bool _acceptedTerms = false;
  String? _selectedCountry;
  double _satisfaction = 3;

  String _savedName = '';
  String _savedEmail = '';
  String _savedAge = '';
  String _savedCountry = '';

  final List<({Key key, String text})> _registrations = [];

  final List<String> _countries = [
    'Saudi Arabia',
    'United Arab Emirates',
    'Kuwait',
    'Qatar',
    'Bahrain',
    'Oman',
    'Other',
  ];

  void _submitForm() {
    setState(() => _hasTriedSubmit = true);

    final isValid = _formKey.currentState!.validate();
    if (!isValid) return;

    _formKey.currentState!.save();

    final summary =
        'Name: $_savedName\n'
        'Email: $_savedEmail\n'
        'Age / Phone: $_savedAge\n'
        'Country: $_savedCountry\n'
        'Satisfaction: ${_satisfaction.round()} / 5';

    setState(() {
      _registrations.insert(
        0,
        (key: UniqueKey(), text: '$_savedName — $_savedEmail'),
      );
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registration submitted successfully!')),
    );

    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Registration Summary'),
        content: Text(summary),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _resetForm() {
    _formKey.currentState?.reset();
    _nameController.clear();
    _emailController.clear();
    _passwordController.clear();
    _ageController.clear();

    setState(() {
      _hasTriedSubmit = false;
      _showPassword = false;
      _acceptedTerms = false;
      _selectedCountry = null;
      _satisfaction = 3;
    });
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _ageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registration'),
        actions: [ThemeToggleButton(onToggleTheme: widget.onToggleTheme)],
      ),
      body: SafeArea(
        child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Create Account',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 6),
          Text(
            'Please complete all required fields.',
            style: Theme.of(context).textTheme.bodyLarge,
          ),
          const SizedBox(height: 22),
          Form(
            key: _formKey,
            autovalidateMode: _hasTriedSubmit
                ? AutovalidateMode.onUserInteraction
                : AutovalidateMode.disabled,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                TextFormField(
                  controller: _nameController,
                  textCapitalization: TextCapitalization.words,
                  decoration: const InputDecoration(
                    labelText: 'Full name',
                    prefixIcon: Icon(Icons.person_outline),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your full name.';
                    }
                    if (value.trim().length < 3) {
                      return 'Name must be at least 3 characters.';
                    }
                    return null;
                  },
                  onSaved: (value) => _savedName = value!.trim(),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: 'Email',
                    prefixIcon: Icon(Icons.email_outlined),
                  ),
                  validator: (value) {
                    final email = value?.trim() ?? '';
                    final pattern =
                        r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$';
                    if (email.isEmpty) return 'Please enter your email.';
                    if (!RegExp(pattern).hasMatch(email)) {
                      return 'Enter a valid email address.';
                    }
                    return null;
                  },
                  onSaved: (value) => _savedEmail = value!.trim(),
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _passwordController,
                  obscureText: !_showPassword,
                  decoration: InputDecoration(
                    labelText: 'Password',
                    prefixIcon: const Icon(Icons.lock_outline),
                    suffixIcon: IconButton(
                      tooltip: _showPassword ? 'Hide password' : 'Show password',
                      onPressed: () {
                        setState(() => _showPassword = !_showPassword);
                      },
                      icon: Icon(
                        _showPassword
                            ? Icons.visibility_off
                            : Icons.visibility,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Please enter a password.';
                    }
                    if (value.length < 8) {
                      return 'Password must be at least 8 characters.';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                TextFormField(
                  controller: _ageController,
                  keyboardType: TextInputType.number,
                  inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                  decoration: const InputDecoration(
                    labelText: 'Age or phone number',
                    prefixIcon: Icon(Icons.numbers),
                  ),
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your age or phone number.';
                    }
                    return null;
                  },
                  onSaved: (value) => _savedAge = value!.trim(),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  initialValue: _selectedCountry,
                  decoration: const InputDecoration(
                    labelText: 'Country',
                    prefixIcon: Icon(Icons.public),
                  ),
                  items: _countries
                      .map(
                        (country) => DropdownMenuItem(
                          value: country,
                          child: Text(country),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => _selectedCountry = value);
                  },
                  validator: (value) =>
                      value == null ? 'Please select your country.' : null,
                  onSaved: (value) => _savedCountry = value ?? '',
                ),
                const SizedBox(height: 8),
                FormField<bool>(
                  initialValue: false,
                  validator: (value) => value == true
                      ? null
                      : 'You must accept the terms and conditions.',
                  builder: (field) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        title: const Text('I accept the Terms and Conditions'),
                        value: field.value ?? false,
                        onChanged: (value) {
                          field.didChange(value);
                          setState(() => _acceptedTerms = value ?? false);
                        },
                      ),
                      if (field.hasError)
                        Padding(
                          padding: const EdgeInsets.only(left: 12),
                          child: Text(
                            field.errorText!,
                            style: Theme.of(context)
                                .textTheme
                                .bodySmall
                                ?.copyWith(color: colors.error),
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  'Satisfaction level: ${_satisfaction.round()} / 5',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Slider(
                  value: _satisfaction,
                  min: 1,
                  max: 5,
                  divisions: 4,
                  label: _satisfaction.round().toString(),
                  onChanged: (value) {
                    setState(() => _satisfaction = value);
                  },
                ),
                const SizedBox(height: 18),
                FilledButton.icon(
                  onPressed: _submitForm,
                  icon: const Icon(Icons.check_circle_outline),
                  label: const Text('Submit'),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _resetForm,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 28),
          Text(
            'Submitted Registrations',
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          if (_registrations.isEmpty)
            const Text('No registrations submitted yet.')
          else
            ..._registrations.asMap().entries.map((entry) {
              final index = entry.key;
              final registration = entry.value;
              return Dismissible(
                key: registration.key,
                direction: DismissDirection.endToStart,
                background: Container(
                  alignment: Alignment.centerRight,
                  padding: const EdgeInsets.only(right: 20),
                  color: colors.error,
                  child: Icon(Icons.delete, color: colors.onError),
                ),
                onDismissed: (_) {
                  setState(() => _registrations.removeAt(index));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Registration deleted.')),
                  );
                },
                child: Card(
                  child: ListTile(
                    leading: const CircleAvatar(child: Icon(Icons.person)),
                    title: Text(registration.text),
                    subtitle: const Text('Swipe left to delete'),
                  ),
                ),
              );
            }),
        ],
        ),
      ),
    );
  }
}
