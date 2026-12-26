import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../l10n/app_localizations.dart';
import 'login_rings.dart';

/// The "Palm Rings" login design: rings spreading from the logo on a coloured
/// top, with [child] on a white sheet below.
class LoginLayout extends StatelessWidget {
  const LoginLayout({
    super.key,
    required this.compact,
    required this.onBack,
    required this.child,
  });

  /// A smaller header, for the OTP step.
  final bool compact;
  final VoidCallback onBack;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    const palette = AppColors.active;
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context);
    final height = MediaQuery.sizeOf(context).height;
    final logo = compact ? 100.0 : 136.0;
    final headerHeight = compact
        ? (height * 0.30).clamp(230.0, 280.0)
        : (height * 0.43).clamp(300.0, 380.0);
    final light =
        ThemeData.estimateBrightnessForColor(palette.header) ==
        Brightness.light;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: light ? SystemUiOverlayStyle.dark : SystemUiOverlayStyle.light,
      child: ColoredBox(
        color: palette.header,
        child: LayoutBuilder(
          builder: (context, constraints) => SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(minHeight: constraints.maxHeight),
              child: IntrinsicHeight(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ClipRect(
                      child: LoginRings(
                        color: palette.headerRing,
                        centreFromTop:
                            MediaQuery.paddingOf(context).top +
                            (compact ? 40 : 56) +
                            logo / 2,
                        firstRadius: logo / 2 + 20,
                        child: SafeArea(
                          bottom: false,
                          child: SizedBox(
                            height: headerHeight,
                            child: Stack(
                              alignment: Alignment.topCenter,
                              children: [
                                Positioned(
                                  left: 8,
                                  top: 4,
                                  child: IconButton(
                                    tooltip: l.back,
                                    color: palette.onHeader,
                                    icon: const Icon(Icons.arrow_back_ios_new),
                                    onPressed: onBack,
                                  ),
                                ),
                                Positioned(
                                  top: compact ? 40 : 56,
                                  left: 16,
                                  right: 16,
                                  child: Column(
                                    children: [
                                      Image.asset(
                                        'assets/images/logo.png',
                                        width: logo,
                                        height: logo,
                                      ),
                                      SizedBox(height: compact ? 16 : 28),
                                      Text(
                                        l.appName,
                                        style: theme.textTheme.headlineLarge
                                            ?.copyWith(
                                              color: palette.onHeader,
                                              fontSize: compact ? 22 : 30,
                                            ),
                                      ),
                                      if (!compact)
                                        Text(
                                          l.motto,
                                          textAlign: TextAlign.center,
                                          style: theme.textTheme.bodyLarge
                                              ?.copyWith(
                                                color: palette.onHeader
                                                    .withValues(alpha: 0.8),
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
                    Expanded(
                      child: Material(
                        color: theme.colorScheme.surface,
                        borderRadius: const BorderRadius.vertical(
                          top: Radius.circular(36),
                        ),
                        child: SafeArea(
                          top: false,
                          child: Padding(
                            padding: const EdgeInsets.fromLTRB(24, 28, 24, 12),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                child,
                                const Spacer(),
                                const SizedBox(height: 12),
                                Text(
                                  l.developedByName(AppConstants.developerName),
                                  textAlign: TextAlign.center,
                                  style: theme.textTheme.bodySmall?.copyWith(
                                    color: theme.colorScheme.outline,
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
            ),
          ),
        ),
      ),
    );
  }
}
