// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../data/destination_data.dart';
import '../../data/profile_store.dart';
import '../../models/user_profile.dart';
import '../../widgets/pill_button.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/asset_photo.dart';
import '../main_navigation_screen.dart';
import 'auth_widgets.dart';
import 'register_screen.dart';

/// UI-only login screen with simple empty-field validation and password toggle.
class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _obscurePassword = true;
  bool _showWarning = false;
  bool _isSigningIn = false;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _clearWarningIfVisible() {
    if (_showWarning) {
      setState(() => _showWarning = false);
    }
  }

  Future<void> _signIn() async {
    final email = _emailController.text.trim();
    if (email.isEmpty || _passwordController.text.isEmpty) {
      setState(() => _showWarning = true);
      return;
    }
    setState(() {
      _showWarning = false;
      _isSigningIn = true;
    });
    final savedProfile = await ProfileStore().load();
    final profile = savedProfile?.email == email
        ? savedProfile!
        : UserProfile(email: email);
    if (!mounted) return;
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(
        builder: (_) => MainNavigationScreen(profile: profile),
      ),
    );
  }

  void _showOAuthNotice(String provider) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          '$provider sign-in is unavailable until OAuth is configured.',
        ),
      ),
    );
  }

  void _showPasswordRecoveryNotice() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Password recovery is not available in this prototype.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness: Brightness.dark,
      ),
      child: Scaffold(
        backgroundColor: AppColors.warmBackground,
        body: LayoutBuilder(
          builder: (context, constraints) {
            final heroHeight = (constraints.maxHeight * 0.38).clamp(220.0, 340.0);
            final sheetTop = heroHeight - 32;

            return SingleChildScrollView(
              keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      top: 0,
                      left: 0,
                      right: 0,
                      height: heroHeight,
                      child: Stack(
                        fit: StackFit.expand,
                        children: [
                          AssetPhoto(
                            assetPath: destinationsData.first.imageAsset,
                            fallbackLabel: AppStrings.appName,
                          ),
                          const DecoratedBox(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [Color(0x55000000), Color(0xB8000000)],
                              ),
                            ),
                          ),
                          SafeArea(
                            bottom: false,
                            child: Center(
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  maxWidth: 480,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(
                                    22,
                                    16,
                                    22,
                                    48,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.all(4),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(14),
                                            ),
                                            child: const AppLogo(size: 36),
                                          ),
                                          const SizedBox(width: 10),
                                          const Flexible(
                                            child: Text(
                                              AppStrings.appName,
                                              maxLines: 1,
                                              overflow: TextOverflow.ellipsis,
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 15,
                                                fontWeight: FontWeight.w700,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const Spacer(),
                                      const Text(
                                        'Find your next moment in Indonesia.',
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 22,
                                          height: 1.2,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(top: sheetTop),
                      child: Container(
                        width: double.infinity,
                        constraints: BoxConstraints(
                          minHeight: constraints.maxHeight - sheetTop,
                        ),
                        padding: const EdgeInsets.fromLTRB(24, 26, 24, 32),
                        decoration: const BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: BorderRadius.vertical(
                            top: Radius.circular(32),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Color(0x16000000),
                              blurRadius: 18,
                              offset: Offset(0, -5),
                            ),
                          ],
                        ),
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 480),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  AppStrings.loginTitle,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineLarge
                                      ?.copyWith(
                                        color: AppColors.ink,
                                        fontWeight: FontWeight.bold,
                                      ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  AppStrings.loginSubtitle,
                                  style: const TextStyle(
                                    color: AppColors.textMuted,
                                    fontSize: 14,
                                    height: 1.45,
                                  ),
                                ),
                                if (_showWarning) ...[
                                  const SizedBox(height: 18),
                                  const AuthWarningBanner(
                                    message: AppStrings.loginEmptyWarning,
                                  ),
                                ],
                                const SizedBox(height: 22),
                                AuthInputPill(
                                  controller: _emailController,
                                  hint: 'Email address',
                                  icon: Icons.mail_outline_rounded,
                                  keyboardType: TextInputType.emailAddress,
                                  textInputAction: TextInputAction.next,
                                  autofillHints: const [AutofillHints.email],
                                  onChanged: (_) => _clearWarningIfVisible(),
                                  fillColor: AppColors.inputBackground,
                                ),
                                const SizedBox(height: 12),
                                AuthInputPill(
                                  controller: _passwordController,
                                  hint: 'Password',
                                  icon: Icons.lock_outline_rounded,
                                  obscureText: _obscurePassword,
                                  textInputAction: TextInputAction.done,
                                  autofillHints: const [AutofillHints.password],
                                  onChanged: (_) => _clearWarningIfVisible(),
                                  onSubmitted: (_) {
                                    if (!_isSigningIn) _signIn();
                                  },
                                  fillColor: AppColors.inputBackground,
                                  suffix: IconButton(
                                    onPressed: () => setState(
                                      () =>
                                          _obscurePassword = !_obscurePassword,
                                    ),
                                    tooltip: _obscurePassword
                                        ? 'Show password'
                                        : 'Hide password',
                                    icon: Icon(
                                      _obscurePassword
                                          ? Icons.visibility_outlined
                                          : Icons.visibility_off_outlined,
                                      color: AppColors.textMuted,
                                      size: 20,
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.centerRight,
                                  child: TextButton(
                                    onPressed: _showPasswordRecoveryNotice,
                                    style: TextButton.styleFrom(
                                      foregroundColor: AppColors.deepTeal,
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 8,
                                      ),
                                    ),
                                    child: const Text('Forgot Password?'),
                                  ),
                                ),
                                const SizedBox(height: 8),
                                PillButton(
                                  label: _isSigningIn
                                      ? 'Signing in...'
                                      : AppStrings.signIn,
                                  isLoading: _isSigningIn,
                                  onPressed: _isSigningIn ? null : _signIn,
                                  background: AppColors.pureBlack,
                                  foreground: AppColors.surface,
                                ),
                                const SizedBox(height: 18),
                                const Row(
                                  children: [
                                    Expanded(
                                      child: Divider(
                                        color: AppColors.borderLight,
                                      ),
                                    ),
                                    Padding(
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 12,
                                      ),
                                      child: Text(
                                        'Or continue with',
                                        style: TextStyle(
                                          color: AppColors.textMuted,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: Divider(
                                        color: AppColors.borderLight,
                                      ),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 12),
                                Row(
                                  children: [
                                    SocialLoginButton(
                                      label: 'Google',
                                      logo: Image.asset(
                                        'assets/brand/google_logo.png',
                                        key: const ValueKey('google-logo'),
                                        width: 20,
                                        height: 20,
                                        cacheWidth: 64,
                                        filterQuality: FilterQuality.medium,
                                      ),
                                      onPressed: () =>
                                          _showOAuthNotice('Google'),
                                    ),
                                    const SizedBox(width: 12),
                                    SocialLoginButton(
                                      label: 'Facebook',
                                      logo: Image.asset(
                                        'assets/brand/facebook_logo.png',
                                        key: const ValueKey('facebook-logo'),
                                        width: 20,
                                        height: 20,
                                        cacheWidth: 64,
                                        fit: BoxFit.contain,
                                        filterQuality: FilterQuality.medium,
                                      ),
                                      onPressed: () =>
                                          _showOAuthNotice('Facebook'),
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 16),
                                Center(
                                  child: Wrap(
                                    alignment: WrapAlignment.center,
                                    crossAxisAlignment:
                                        WrapCrossAlignment.center,
                                    children: [
                                      const Text(
                                        AppStrings.noAccountPrompt,
                                        style: TextStyle(
                                          color: AppColors.textMuted,
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () => Navigator.of(context).push(
                                          MaterialPageRoute<void>(
                                            builder: (_) =>
                                                const RegisterScreen(),
                                          ),
                                        ),
                                        style: TextButton.styleFrom(
                                          foregroundColor: AppColors.deepTeal,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 6,
                                          ),
                                          minimumSize: const Size(0, 36),
                                          tapTargetSize:
                                              MaterialTapTargetSize.shrinkWrap,
                                        ),
                                        child: const Text(
                                          AppStrings.signUp,
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
