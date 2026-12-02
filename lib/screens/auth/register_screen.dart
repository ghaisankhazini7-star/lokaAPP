// ignore: deprecated_member_use
import 'package:flutter/material.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../data/profile_store.dart';
import '../../models/user_profile.dart';
import '../../widgets/circle_action_button.dart';
import '../../widgets/pill_button.dart';
import '../main_navigation_screen.dart';
import 'auth_widgets.dart';

/// UI-only registration screen accessed from the Login "Sign Up" prompt.
class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _showWarning = false;
  bool _isCreatingAccount = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _clearWarningIfVisible() {
    if (_showWarning) {
      setState(() => _showWarning = false);
    }
  }

  Future<void> _createAccount() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    if (name.isEmpty || email.isEmpty || _passwordController.text.isEmpty) {
      setState(() => _showWarning = true);
      return;
    }
    setState(() {
      _showWarning = false;
      _isCreatingAccount = true;
    });
    final profile = UserProfile(fullName: name, email: email);
    final saved = await ProfileStore().save(profile);
    if (!mounted) return;
    setState(() => _isCreatingAccount = false);
    if (!saved) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Profile could not be saved. Try again.')),
      );
      return;
    }

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (_) => MainNavigationScreen(profile: profile),
      ),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      leading: CircleActionButton(
        icon: Icons.chevron_left_rounded,
        onPressed: () => Navigator.of(context).pop(),
        iconSize: 24,
        semanticLabel: 'Back to login',
      ),
      title: AppStrings.registerTitle,
      subtitle: AppStrings.registerSubtitle,
      warning: _showWarning ? AppStrings.registerEmptyWarning : null,
      children: [
        AuthInputPill(
          controller: _nameController,
          hint: 'Full name',
          icon: Icons.person_outline_rounded,
          keyboardType: TextInputType.name,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.name],
          onChanged: (_) => _clearWarningIfVisible(),
        ),
        const SizedBox(height: 12),
        AuthInputPill(
          controller: _emailController,
          hint: 'Email address',
          icon: Icons.mail_outline_rounded,
          keyboardType: TextInputType.emailAddress,
          textInputAction: TextInputAction.next,
          autofillHints: const [AutofillHints.email],
          onChanged: (_) => _clearWarningIfVisible(),
        ),
        const SizedBox(height: 12),
        AuthInputPill(
          controller: _passwordController,
          hint: 'Password',
          icon: Icons.lock_outline_rounded,
          obscureText: _obscurePassword,
          textInputAction: TextInputAction.done,
          autofillHints: const [AutofillHints.newPassword],
          onChanged: (_) => _clearWarningIfVisible(),
          onSubmitted: (_) {
            if (!_isCreatingAccount) _createAccount();
          },
          suffix: IconButton(
            onPressed: () =>
                setState(() => _obscurePassword = !_obscurePassword),
            tooltip: _obscurePassword ? 'Show password' : 'Hide password',
            icon: Icon(
              _obscurePassword
                  ? Icons.visibility_outlined
                  : Icons.visibility_off_outlined,
              color: AppColors.textMuted,
              size: 20,
            ),
          ),
        ),
        const SizedBox(height: 24),
        PillButton(
          label: _isCreatingAccount ? 'Creating...' : AppStrings.createAccount,
          isLoading: _isCreatingAccount,
          onPressed: _isCreatingAccount ? null : _createAccount,
        ),
      ],
    );
  }
}
