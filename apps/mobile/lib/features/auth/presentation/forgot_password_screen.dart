import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import 'auth_error_text.dart';
import 'auth_scaffold.dart';

class ForgotPasswordScreen extends ConsumerStatefulWidget {
  const ForgotPasswordScreen({super.key});

  @override
  ConsumerState<ForgotPasswordScreen> createState() =>
      _ForgotPasswordScreenState();
}

class _ForgotPasswordScreenState extends ConsumerState<ForgotPasswordScreen> {
  final _emailController = TextEditingController();
  String? _emailError;
  String? _serverError;
  bool _submitting = false;
  bool _sent = false;

  @override
  void dispose() {
    _emailController.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final emailError = emailFieldError(l10n, _emailController.text);
    setState(() {
      _emailError = emailError;
      _serverError = null;
    });
    if (emailError != null) {
      return;
    }
    setState(() => _submitting = true);
    try {
      await ref
          .read(authControllerProvider.notifier)
          .forgotPassword(_emailController.text);
      if (mounted) {
        setState(() => _sent = true);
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
    return AuthPageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuthBackLink(
            label: l10n.signInButton,
            onTap: () => context.go('/sign-in'),
          ),
          const SizedBox(height: AppSpacing.xl),
          const AuthIconBadge(icon: Icons.key_rounded),
          const SizedBox(height: AppSpacing.xl),
          AuthHeading(
            title: l10n.forgotPasswordTitle,
            subtitle: l10n.forgotPasswordSubtitle,
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_serverError != null) ...[
            AuthErrorBanner(message: _serverError!),
            const SizedBox(height: AppSpacing.xl),
          ],
          ReliabilityTextField(
            controller: _emailController,
            label: l10n.emailLabel,
            errorText: _emailError,
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.email],
            onSubmitted: (_) => _submit(),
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
          const SizedBox(height: AppSpacing.xxl),
          ReliabilityPrimaryButton(
            label: l10n.sendResetLink,
            isLoading: _submitting,
            onPressed: _submitting ? null : _submit,
          ),
          if (_sent) ...[
            const SizedBox(height: AppSpacing.lg),
            GlassSurface(
              blur: false,
              padding: const EdgeInsets.all(AppSpacing.lg),
              child: Row(
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: AppColors.ink,
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Expanded(
                    child: Text(
                      l10n.resetLinkSent,
                      style: ReliabilityTypography.style(
                        size: 14,
                        weight: FontWeight.w400,
                        height: 1.4,
                        color: AppColors.text,
                        tabular: false,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}
