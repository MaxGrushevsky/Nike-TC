import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import '../../widgets/auth_text_field.dart';
import '../../widgets/password_field_with_strength.dart';
import '../../widgets/password_strength_bar.dart';

final authTextFieldComponent = WidgetbookComponent(
  name: 'AuthTextField',
  useCases: [
    WidgetbookUseCase(
      name: 'Default',
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: AuthTextField(
            controller: TextEditingController(text: 'member@nike.com'),
            labelText: 'Email',
            keyboardType: TextInputType.emailAddress,
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'With Error',
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: AuthTextField(
            controller: TextEditingController(text: 'invalid'),
            labelText: 'Email',
            errorText: 'Please enter a valid email address.',
          ),
        );
      },
    ),
    WidgetbookUseCase(
      name: 'Password Obscured',
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: AuthTextField(
            controller: TextEditingController(text: 'secret123'),
            labelText: 'Password',
            obscureText: true,
          ),
        );
      },
    ),
  ],
);

final passwordStrengthBarComponent = WidgetbookComponent(
  name: 'PasswordStrengthBar',
  useCases: [
    WidgetbookUseCase(
      name: 'Weak',
      builder: (context) => const Padding(
        padding: EdgeInsets.all(24),
        child: PasswordStrengthBar(password: '123'),
      ),
    ),
    WidgetbookUseCase(
      name: 'Medium',
      builder: (context) => const Padding(
        padding: EdgeInsets.all(24),
        child: PasswordStrengthBar(password: 'Nike2024'),
      ),
    ),
    WidgetbookUseCase(
      name: 'Strong',
      builder: (context) => const Padding(
        padding: EdgeInsets.all(24),
        child: PasswordStrengthBar(password: 'Nike#TrainingClub!2026'),
      ),
    ),
  ],
);

final passwordFieldWithStrengthComponent = WidgetbookComponent(
  name: 'PasswordFieldWithStrength',
  useCases: [
    WidgetbookUseCase(
      name: 'Interactive',
      builder: (context) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: _PasswordFieldStory(),
        );
      },
    ),
  ],
);

class _PasswordFieldStory extends StatefulWidget {
  @override
  State<_PasswordFieldStory> createState() => _PasswordFieldStoryState();
}

class _PasswordFieldStoryState extends State<_PasswordFieldStory> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: 'Nike');
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PasswordFieldWithStrength(
      controller: _controller,
      errorText: null,
      onChanged: (_) => setState(() {}),
    );
  }
}
