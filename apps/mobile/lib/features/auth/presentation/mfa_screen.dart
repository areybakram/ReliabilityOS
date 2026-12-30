import 'package:design_system/design_system.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/auth_controller.dart';
import '../domain/auth_state.dart';
import 'auth_error_text.dart';
import 'auth_scaffold.dart';

class MfaScreen extends ConsumerStatefulWidget {
  const MfaScreen({super.key});

  @override
  ConsumerState<MfaScreen> createState() => _MfaScreenState();
}

class _MfaScreenState extends ConsumerState<MfaScreen> {
  final _codeController = TextEditingController();
  final _recoveryController = TextEditingController();
  final _codeFocusNode = FocusNode();
  bool _useRecovery = false;
  bool _submitting = false;
  String? _fieldError;
  String? _serverError;

  @override
  void dispose() {
    _codeController.dispose();
    _recoveryController.dispose();
    _codeFocusNode.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    if (_useRecovery) {
      final error = requiredFieldError(l10n, _recoveryController.text);
      setState(() {
        _fieldError = error;
        _serverError = null;
      });
      if (error != null) {
        return;
      }
    } else {
      final code = _codeController.text.trim();
      final error = RegExp(r'^[0-9]{6}$').hasMatch(code)
          ? null
          : l10n.mfaCodeInvalid;
      setState(() {
        _fieldError = error;
        _serverError = null;
      });
      if (error != null) {
        return;
      }
    }

    setState(() => _submitting = true);
    try {
      final controller = ref.read(authControllerProvider.notifier);
      if (_useRecovery) {
        await controller.verifyRecoveryCode(_recoveryController.text);
      } else {
        await controller.verifyMfa(_codeController.text.trim());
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

  void _backToSignIn() {
    ref.read(authControllerProvider.notifier).returnToSignIn();
    context.go('/sign-in');
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final authState = ref.watch(authControllerProvider).value;
    if (authState?.phase != AuthPhase.mfaRequired) {
      return const AuthPageScaffold(child: SizedBox.shrink());
    }

    return AuthPageScaffold(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          AuthBackLink(label: l10n.signInButton, onTap: _backToSignIn),
          const SizedBox(height: AppSpacing.xl),
          const AuthIconBadge(icon: Icons.verified_user_outlined),
          const SizedBox(height: AppSpacing.xl),
          AuthHeading(
            title: _useRecovery ? l10n.mfaRecoveryTitle : l10n.mfaTitle,
            subtitle: _useRecovery
                ? l10n.mfaRecoverySubtitle
                : l10n.mfaSubtitle,
          ),
          const SizedBox(height: AppSpacing.xxl),
          if (_serverError != null) ...[
            AuthErrorBanner(message: _serverError!),
            const SizedBox(height: AppSpacing.xl),
          ],
          if (_useRecovery)
            ReliabilityTextField(
              controller: _recoveryController,
              label: l10n.recoveryCodeLabel,
              errorText: _fieldError,
              textInputAction: TextInputAction.done,
              onSubmitted: (_) => _submit(),
            )
          else ...[
            Semantics(
              label: l10n.mfaCodeLabel,
              textField: true,
              child: _CodeBoxesField(
                controller: _codeController,
                focusNode: _codeFocusNode,
                onChanged: (_) {
                  if (_fieldError != null || _serverError != null) {
                    setState(() {
                      _fieldError = null;
                      _serverError = null;
                    });
                  }
                },
              ),
            ),
            if (_fieldError != null) ...[
              const SizedBox(height: AppSpacing.sm),
              Text(
                _fieldError!,
                style: ReliabilityTypography.style(
                  size: 13,
                  color: AppColors.mint,
                  tabular: false,
                ),
              ),
            ],
          ],
          const SizedBox(height: AppSpacing.xxl),
          ReliabilityPrimaryButton(
            label: _useRecovery
                ? l10n.mfaVerifyRecoveryButton
                : l10n.mfaVerifyButton,
            isLoading: _submitting,
            onPressed: _submitting ? null : _submit,
          ),
          const SizedBox(height: AppSpacing.md),
          Center(
            child: TextButton(
              onPressed: _submitting
                  ? null
                  : () {
                      setState(() {
                        _useRecovery = !_useRecovery;
                        _fieldError = null;
                        _serverError = null;
                      });
                    },
              child: Text(
                _useRecovery ? l10n.mfaUseAuthenticator : l10n.mfaUseRecovery,
                style: ReliabilityTypography.style(
                  size: 15,
                  weight: FontWeight.w500,
                  color: AppColors.primary,
                  tabular: false,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CodeBoxesField extends StatelessWidget {
  const _CodeBoxesField({
    required this.controller,
    required this.focusNode,
    required this.onChanged,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        const gap = AppSpacing.sm;
        final rawWidth = (constraints.maxWidth - gap * 5) / 6;
        final boxWidth = rawWidth.clamp(44.0, 64.0);
        return GestureDetector(
          onTap: focusNode.requestFocus,
          child: Stack(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: List.generate(6, (index) {
                  final text = controller.text;
                  final character = index < text.length ? text[index] : '';
                  final active = index == text.length && focusNode.hasFocus;
                  return Container(
                    width: boxWidth,
                    height: 60,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.surfaceSolid,
                      borderRadius: BorderRadius.circular(AppRadii.md),
                      border: Border.all(
                        color: active
                            ? AppColors.primary
                            : AppColors.glassBorder,
                        width: active ? 1.5 : 1,
                      ),
                    ),
                    child: Text(
                      character,
                      style: ReliabilityTypography.style(
                        size: 24,
                        weight: FontWeight.w500,
                      ),
                    ),
                  );
                }),
              ),
              Positioned.fill(
                child: Opacity(
                  opacity: 0.01,
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    keyboardType: TextInputType.number,
                    maxLength: 6,
                    showCursor: false,
                    enableInteractiveSelection: false,
                    style: const TextStyle(color: Colors.transparent),
                    cursorColor: Colors.transparent,
                    decoration: const InputDecoration(
                      counterText: '',
                      border: InputBorder.none,
                      contentPadding: EdgeInsets.zero,
                    ),
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                    onChanged: onChanged,
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
