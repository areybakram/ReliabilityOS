import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import '../domain/auth_failure.dart';
import '../domain/auth_models.dart';
import 'auth_error_text.dart';
import 'auth_scaffold.dart';

class AcceptInvitationScreen extends ConsumerStatefulWidget {
  const AcceptInvitationScreen({required this.token, super.key});

  final String token;

  @override
  ConsumerState<AcceptInvitationScreen> createState() =>
      _AcceptInvitationScreenState();
}

class _AcceptInvitationScreenState
    extends ConsumerState<AcceptInvitationScreen> {
  final _fullNameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  InvitationPreview? _preview;
  Object? _loadError;
  bool _loading = true;
  bool _accepting = false;
  bool _obscure = true;
  String? _fullNameError;
  String? _passwordError;
  String? _serverError;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    if (widget.token.isEmpty) {
      setState(() {
        _loading = false;
        _loadError = const AuthFailure(code: 'invitation_not_found');
      });
      return;
    }
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      final preview = await ref
          .read(authControllerProvider.notifier)
          .fetchInvitationPreview(widget.token);
      if (mounted) {
        _emailController.text = preview.email;
        setState(() {
          _preview = preview;
          _loading = false;
        });
      }
    } on Object catch (error) {
      if (mounted) {
        setState(() {
          _loadError = error;
          _loading = false;
        });
      }
    }
  }

  Future<void> _accept() async {
    final l10n = AppLocalizations.of(context);
    final fullNameError = requiredFieldError(l10n, _fullNameController.text);
    final passwordError = _passwordController.text.length < 12
        ? l10n.passwordTooShort
        : null;
    setState(() {
      _fullNameError = fullNameError;
      _passwordError = passwordError;
      _serverError = null;
    });
    if (fullNameError != null || passwordError != null) {
      return;
    }
    setState(() => _accepting = true);
    try {
      await ref
          .read(authControllerProvider.notifier)
          .acceptInvitation(
            token: widget.token,
            fullName: _fullNameController.text,
            password: _passwordController.text,
          );
    } on Object catch (error) {
      if (mounted) {
        setState(() => _serverError = authErrorText(l10n, error));
      }
    } finally {
      if (mounted) {
        setState(() => _accepting = false);
      }
    }
  }

  int _passwordScore(String password) {
    if (password.isEmpty) {
      return 0;
    }
    var score = 0;
    if (password.length >= 12) {
      score++;
    }
    final hasLetter = RegExp('[A-Za-z]').hasMatch(password);
    final hasDigit = RegExp('[0-9]').hasMatch(password);
    if (hasLetter && hasDigit) {
      score++;
    }
    if (password.length >= 16 || RegExp('[^A-Za-z0-9]').hasMatch(password)) {
      score++;
    }
    return score;
  }

  String? _strengthLabel(AppLocalizations l10n, String password) {
    if (password.isEmpty) {
      return null;
    }
    return switch (_passwordScore(password)) {
      >= 3 => l10n.passwordStrengthStrong,
      2 => l10n.passwordStrengthMedium,
      _ => l10n.passwordStrengthWeak,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    if (_loading) {
      return AuthPageScaffold(
        child: StateView(
          type: StateViewType.loading,
          title: l10n.invitationLoadingTitle,
          message: l10n.invitationLoadingBody,
        ),
      );
    }

    if (_loadError != null || _preview == null) {
      final error = _loadError;
      final invalid =
          error is AuthFailure &&
          (error.code == 'invitation_expired' ||
              error.code == 'gone' ||
              error.code == 'invitation_not_found');
      if (invalid) {
        return AuthPageScaffold(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: AppSpacing.xxxl),
              const AuthIconBadge(icon: Icons.mark_email_unread_outlined),
              const SizedBox(height: AppSpacing.xl),
              AuthHeading(
                title: l10n.invitationExpiredTitle,
                subtitle: l10n.invitationExpiredBody,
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
            const SizedBox(height: AppSpacing.xxxl),
            StateView(
              type: StateViewType.error,
              title: l10n.invitationLoadFailedTitle,
              message: error == null
                  ? l10n.errorUnexpected
                  : authErrorText(l10n, error),
              actionLabel: l10n.retry,
              onAction: _load,
            ),
          ],
        ),
      );
    }

    final preview = _preview!;
    final roleText = roleLabel(l10n, preview.role);
    final password = _passwordController.text;
    final score = _passwordScore(password);
    final strength = _strengthLabel(l10n, password);

    return AuthPageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const BrandMark(size: 72),
          const SizedBox(height: AppSpacing.xl),
          Text(
            l10n.acceptInvitationJoin(preview.organizationName),
            style: Theme.of(context).textTheme.headlineLarge,
          ),
          const SizedBox(height: AppSpacing.sm),
          Text(
            l10n.acceptInvitationInvited(preview.inviterName, roleText),
            style: ReliabilityTypography.style(
              size: 16,
              color: AppColors.textMuted,
              tabular: false,
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_serverError != null) ...[
            AuthErrorBanner(message: _serverError!),
            const SizedBox(height: AppSpacing.xl),
          ],
          ReliabilityTextField(
            controller: _fullNameController,
            label: l10n.fullNameLabel,
            errorText: _fullNameError,
            textInputAction: TextInputAction.next,
            autofillHints: const [AutofillHints.name],
          ),
          const SizedBox(height: AppSpacing.lg),
          ReliabilityTextField(
            controller: _emailController,
            label: l10n.emailLabel,
            readOnly: true,
            suffixIcon: const Icon(
              Icons.lock_outline_rounded,
              color: AppColors.textMuted,
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
          ReliabilityTextField(
            controller: _passwordController,
            label: l10n.createPasswordLabel,
            errorText: _passwordError,
            obscureText: _obscure,
            textInputAction: TextInputAction.done,
            autofillHints: const [AutofillHints.newPassword],
            onChanged: (_) => setState(() {}),
            onSubmitted: (_) => _accept(),
            suffixIcon: IconButton(
              tooltip: _obscure ? l10n.showPassword : l10n.hidePassword,
              onPressed: () => setState(() => _obscure = !_obscure),
              icon: Icon(
                _obscure ? Icons.lock_outline_rounded : Icons.lock_open_rounded,
                color: AppColors.textMuted,
              ),
            ),
          ),
          const SizedBox(height: AppSpacing.sm),
          Row(
            children: List.generate(6, (index) {
              final filled = index < score * 2;
              return Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: AppSpacing.xxs),
                  child: Container(
                    height: 6,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(AppRadii.xs),
                      color: filled ? AppColors.primary : AppColors.glassBorder,
                    ),
                  ),
                ),
              );
            }),
          ),
          const SizedBox(height: AppSpacing.xs),
          Text(
            strength ?? l10n.passwordHint,
            style: ReliabilityTypography.style(
              size: 13,
              color: strength == null ? AppColors.textMuted : AppColors.primary,
              tabular: false,
            ),
          ),
          const SizedBox(height: AppSpacing.xl),
          GlassSurface(
            blur: false,
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.roleCapabilityTitle(roleText),
                  style: ReliabilityTypography.style(
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  roleCapabilityText(l10n, preview.role),
                  style: ReliabilityTypography.style(
                    size: 14,
                    weight: FontWeight.w400,
                    height: 1.45,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.xxl),
          ReliabilityPrimaryButton(
            label: l10n.acceptInvitationButton,
            isLoading: _accepting,
            onPressed: _accepting ? null : _accept,
          ),
        ],
      ),
    );
  }
}
