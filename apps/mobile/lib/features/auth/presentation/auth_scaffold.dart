import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';

class AuthPageScaffold extends StatelessWidget {
  const AuthPageScaffold({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      body: GlowBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xxxl,
            ),
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: AppSizes.maxContentWidth,
                ),
                child: child,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class AuthBackLink extends StatelessWidget {
  const AuthBackLink({required this.label, required this.onTap, super.key});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Semantics(
        button: true,
        label: label,
        child: InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const GlassSurface(
                  borderRadius: AppRadii.pill,
                  padding: EdgeInsets.zero,
                  blur: false,
                  child: SizedBox.square(
                    dimension: AppSizes.minimumTouchTarget,
                    child: Icon(
                      Icons.chevron_left_rounded,
                      color: AppColors.text,
                    ),
                  ),
                ),
                const SizedBox(width: AppSpacing.md),
                Text(
                  label,
                  style: ReliabilityTypography.style(
                    size: 16,
                    weight: FontWeight.w400,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class AuthIconBadge extends StatelessWidget {
  const AuthIconBadge({required this.icon, super.key});

  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: AppColors.primary.withValues(alpha: 0.08),
        border: Border.all(color: AppColors.green.withValues(alpha: 0.55)),
      ),
      alignment: Alignment.center,
      child: Icon(icon, color: AppColors.primary, size: AppSizes.iconLarge),
    );
  }
}

class AuthHeading extends StatelessWidget {
  const AuthHeading({required this.title, required this.subtitle, super.key});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: theme.textTheme.headlineLarge),
        const SizedBox(height: AppSpacing.sm),
        Text(
          subtitle,
          style: ReliabilityTypography.style(
            size: 16,
            weight: FontWeight.w400,
            height: 1.4,
            color: AppColors.textMuted,
            tabular: false,
          ),
        ),
      ],
    );
  }
}

class AuthErrorBanner extends StatelessWidget {
  const AuthErrorBanner({required this.message, super.key});

  final String message;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      blur: false,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: AppColors.mint,
            size: AppSizes.icon,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              message,
              style: ReliabilityTypography.style(
                size: 14,
                weight: FontWeight.w400,
                height: 1.4,
                color: AppColors.mint,
                tabular: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AuthNoticeBanner extends StatelessWidget {
  const AuthNoticeBanner({required this.title, required this.body, super.key});

  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      blur: false,
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: ReliabilityTypography.style(
              size: 18,
              weight: FontWeight.w500,
              color: AppColors.text,
            ),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            body,
            style: ReliabilityTypography.style(
              size: 14,
              weight: FontWeight.w400,
              height: 1.4,
              color: AppColors.textMuted,
              tabular: false,
            ),
          ),
        ],
      ),
    );
  }
}

String? requiredFieldError(AppLocalizations l10n, String value) {
  return value.trim().isEmpty ? l10n.fieldRequired : null;
}

String? emailFieldError(AppLocalizations l10n, String value) {
  final trimmed = value.trim();
  if (trimmed.isEmpty) {
    return l10n.fieldRequired;
  }
  if (!trimmed.contains('@') ||
      trimmed.startsWith('@') ||
      trimmed.endsWith('@')) {
    return l10n.invalidEmail;
  }
  return null;
}
