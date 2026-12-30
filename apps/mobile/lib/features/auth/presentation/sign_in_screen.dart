import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import '../domain/auth_state.dart';
import 'auth_error_text.dart';
import 'auth_scaffold.dart';

class SignInScreen extends ConsumerStatefulWidget {
  const SignInScreen({super.key});

  @override
  ConsumerState<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends ConsumerState<SignInScreen> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  String? _emailError;
  String? _passwordError;
  String? _serverError;
  bool _submitting = false;
  bool _obscurePassword = true;

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final emailError = emailFieldError(l10n, _emailController.text);
    final passwordError = requiredFieldError(l10n, _passwordController.text);
    setState(() {
      _emailError = emailError;
      _passwordError = passwordError;
      _serverError = null;
    });
    if (emailError != null || passwordError != null) {
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref
          .read(authControllerProvider.notifier)
          .signIn(
            email: _emailController.text,
            password: _passwordController.text,
          );
    } on Object catch (error) {
      if (mounted) {
        setState(() => _serverError = authErrorText(l10n, error));
      }
    } finally {
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final authState = ref.watch(authControllerProvider).value;
    final showSessionExpired = authState?.notice == AuthNotice.sessionExpired;

    return AuthPageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BrandMark(size: 72),
          const SizedBox(height: AppSpacing.xl),
          Text(l10n.appTitle, style: theme.textTheme.displaySmall),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.authTagline,
            style: ReliabilityTypography.style(
              size: 16,
              weight: FontWeight.w400,
              color: AppColors.textMuted,
              tabular: false,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (showSessionExpired) ...[
            AuthNoticeBanner(
              title: l10n.sessionExpiredTitle,
              body: l10n.sessionExpiredBody,
            ),
            const SizedBox(height: AppSpacing.xl),
          ],
          if (_serverError != null) ...[
            AuthErrorBanner(message: _serverError!),
            const SizedBox(height: AppSpacing.xl),
          ],
          ReliabilityTextField(
            controller: _emailController,
            label: l10n.emailLabel,
            errorText: _emailError,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.email],
            suffixIcon: const Icon(
              Icons.mail_outline_rounded,
              color: AppColors.textMuted,
            ),
            onChanged: (_) {
              if (_serverError != null) {
                setState(() => _serverError = null);
              }
            },
          ),
          const SizedBox(height: AppSpacing.lg),
          ReliabilityTextField(
            controller: _passwordController,
            label: l10n.passwordLabel,
            errorText: _passwordError,
            obscureText: _obscurePassword,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.password],
            onSubmitted: (_) => _submit(),
            suffixIcon: IconButton(
              tooltip: _obscurePassword ? l10n.showPassword : l10n.hidePassword,
              onPressed: () =>
                  setState(() => _obscurePassword = !_obscurePassword),
              icon: Icon(
                _obscurePassword
                    ? Icons.lock_outline_rounded
                    : Icons.lock_open_rounded,
                color: AppColors.textMuted,
              ),
            ),
            onChanged: (_) {
              if (_serverError != null) {
                setState(() => _serverError = null);
              }
            },
          ),
          const SizedBox(height: AppSpacing.xxl),
          ReliabilityPrimaryButton(
            label: l10n.signInButton,
            isLoading: _submitting,
            onPressed: _submitting ? null : _submit,
          ),
          const SizedBox(height: AppSpacing.md),
          Center(
            child: TextButton(
              onPressed: _submitting
                  ? null
                  : () => context.push('/forgot-password'),
              child: Text(
                l10n.forgotPasswordLink,
                style: ReliabilityTypography.style(
                  size: 15,
                  weight: FontWeight.w500,
                  color: AppColors.primary,
                  tabular: false,
                ),
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.xxxl),
          Center(
            child: Text(
              l10n.invitationHint,
              textAlign: TextAlign.center,
              style: ReliabilityTypography.style(
                size: 14,
                weight: FontWeight.w400,
                height: 1.4,
                color: AppColors.textMuted,
                tabular: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
