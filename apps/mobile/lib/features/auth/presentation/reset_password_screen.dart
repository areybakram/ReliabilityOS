import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import 'auth_error_text.dart';
import 'auth_scaffold.dart';

class ResetPasswordScreen extends ConsumerStatefulWidget {
  const ResetPasswordScreen({required this.token, super.key});

  final String token;

  @override
  ConsumerState<ResetPasswordScreen> createState() =>
      _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends ConsumerState<ResetPasswordScreen> {
  final _passwordController = TextEditingController();
  final _confirmController = TextEditingController();
  String? _passwordError;
  String? _confirmError;
  String? _serverError;
  bool _submitting = false;
  bool _success = false;
  bool _obscure = true;

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final password = _passwordController.text;
    final passwordError = password.length < 12 ? l10n.passwordTooShort : null;
    final confirmError = _confirmController.text != password
        ? l10n.passwordMismatch
        : null;
    setState(() {
      _passwordError = passwordError;
      _confirmError = confirmError;
      _serverError = null;
    });
    if (passwordError != null || confirmError != null) {
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref
          .read(authControllerProvider.notifier)
          .resetPassword(token: widget.token, newPassword: password);
      if (mounted) {
        setState(() => _success = true);
      }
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
    if (widget.token.isEmpty) {
      return AuthPageScaffold(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AuthBackLink(
              label: l10n.signInButton,
              onTap: () => context.go('/sign-in'),
            ),
            const SizedBox(height: AppSpacing.xl),
            StateView(
              type: StateViewType.error,
              title: l10n.missingResetTokenTitle,
              message: l10n.missingResetTokenBody,
              actionLabel: l10n.goToSignIn,
              onAction: () => context.go('/sign-in'),
            ),
          ],
        ),
      );
    }

    if (_success) {
      return AuthPageScaffold(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: AppSpacing.xxxl),
            const AuthIconBadge(icon: Icons.check_rounded),
            const SizedBox(height: AppSpacing.xl),
            AuthHeading(
              title: l10n.resetPasswordSuccessTitle,
              subtitle: l10n.resetPasswordSuccessBody,
            ),
            const SizedBox(height: AppSpacing.xxl),
            ReliabilityPrimaryButton(
              label: l10n.goToSignIn,
              onPressed: () => context.go('/sign-in'),
            ),
          ],
        ),
      );
    }

    return AuthPageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuthBackLink(
            label: l10n.signInButton,
            onTap: () => context.go('/sign-in'),
          ),
          const SizedBox(height: AppSpacing.xl),
          const AuthIconBadge(icon: Icons.lock_reset_rounded),
          const SizedBox(height: AppSpacing.xl),
          AuthHeading(
            title: l10n.resetPasswordTitle,
            subtitle: l10n.resetPasswordSubtitle,
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_serverError != null) ...[
            AuthErrorBanner(message: _serverError!),
            const SizedBox(height: AppSpacing.xl),
          ],
          ReliabilityTextField(
            controller: _passwordController,
            label: l10n.newPasswordLabel,
            errorText: _passwordError,
            obscureText: _obscure,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.newPassword],
            suffixIcon: IconButton(
              tooltip: _obscure ? l10n.showPassword : l10n.hidePassword,
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(
                _obscure ? Icons.lock_outline_rounded : Icons.lock_open_rounded,
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ReliabilityTextField(
            controller: _confirmController,
            label: l10n.confirmPasswordLabel,
            errorText: _confirmError,
            obscureText: _obscure,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            onSubmitted: (_) => _submit(),
          ),
          const SizedBox(height: AppSpacing.xxl),
          ReliabilityPrimaryButton(
            label: l10n.setPasswordButton,
            isLoading: _submitting,
            onPressed: _submitting ? null : _submit,
          ),
        ],
      ),
    );
  }
}
