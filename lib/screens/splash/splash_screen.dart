// ignore: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../core/constants/app_strings.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_theme.dart';
import '../../data/destination_data.dart';
import '../../widgets/app_logo.dart';
import '../../widgets/asset_photo.dart';
import '../../widgets/pill_button.dart';
import '../auth/login_screen.dart';

/// First screen shown when the app launches.
class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      precacheImage(
        ResizeImage(
          AssetImage(destinationsData.first.imageAsset),
          width: AssetPhoto.cacheWidth,
        ),
        context,
      );
    });
  }

  void _goToLogin(BuildContext context) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute<void>(builder: (_) => const LoginScreen()),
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
        backgroundColor: AppColors.deepTeal,
        body: Stack(
          fit: StackFit.expand,
          children: [
            Positioned.fill(
              child: AssetPhoto(
                key: const ValueKey('splash-destination-image'),
                assetPath: destinationsData.first.imageAsset,
                fallbackLabel: AppStrings.appName,
              ),
            ),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                    stops: [0.0, 0.55, 1.0],
                    colors: [
                      Color(0xEB000000),
                      Color(0x66000000),
                      Color(0x33000000),
                    ],
                  ),
                ),
              ),
            ),
            SafeArea(
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final reduceMotion = MediaQuery.disableAnimationsOf(context);
                  return SingleChildScrollView(
                    padding: const EdgeInsets.fromLTRB(28, 28, 28, 28),
                    child: ConstrainedBox(
                      constraints: BoxConstraints(
                        minHeight: constraints.maxHeight - 56,
                      ),
                      child: IntrinsicHeight(
                        child: Center(
                          child: ConstrainedBox(
                            constraints: const BoxConstraints(maxWidth: 480),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                TweenAnimationBuilder<double>(
                                  tween: Tween(
                                    begin: reduceMotion ? 1.0 : 0.90,
                                    end: 1.0,
                                  ),
                                  duration: AppTheme.motionDuration(
                                    context,
                                    const Duration(milliseconds: 420),
                                  ),
                                  curve: AppTheme.easeCurve,
                                  builder: (context, value, child) => Opacity(
                                    opacity: value.clamp(0.0, 1.0),
                                    child: Transform.scale(
                                      scale: value,
                                      child: child,
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(4),
                                        decoration: BoxDecoration(
                                          color: Colors.white.withValues(
                                            alpha: 0.94,
                                          ),
                                          borderRadius: BorderRadius.circular(
                                            14,
                                          ),
                                        ),
                                        child: const AppLogo(size: 42),
                                      ),
                                      const SizedBox(width: 12),
                                      const Flexible(
                                        child: Text(
                                          AppStrings.appName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.w700,
                                            letterSpacing: 0.1,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const Spacer(),
                                const SizedBox(height: 32),
                                TweenAnimationBuilder<double>(
                                  tween: Tween(
                                    begin: reduceMotion ? 1.0 : 0.0,
                                    end: 1.0,
                                  ),
                                  duration: AppTheme.motionDuration(
                                    context,
                                    const Duration(milliseconds: 460),
                                  ),
                                  curve: AppTheme.easeCurve,
                                  builder: (context, value, child) => Opacity(
                                    opacity: value,
                                    child: Transform.translate(
                                      offset: Offset(0, (1 - value) * 14),
                                      child: child,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        AppStrings.splashTitle,
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 42,
                                          height: 1.06,
                                          letterSpacing: -0.6,
                                          fontWeight: FontWeight.w700,
                                        ),
                                      ),
                                      const SizedBox(height: 12),
                                      Text(
                                        AppStrings.splashTagline,
                                        style: TextStyle(
                                          color: Colors.white.withValues(
                                            alpha: 0.86,
                                          ),
                                          fontSize: 16,
                                          height: 1.45,
                                        ),
                                      ),
                                      const SizedBox(height: 28),
                                      PillButton(
                                        label: AppStrings.getStarted,
                                        onPressed: () => _goToLogin(context),
                                        trailing: const Icon(
                                          Icons.arrow_forward_rounded,
                                        ),
                                        background: AppColors.primary,
                                        foreground: AppColors.surface,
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
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
