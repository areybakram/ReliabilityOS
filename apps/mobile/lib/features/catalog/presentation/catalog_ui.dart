import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/catalog_models.dart';

SeverityLevel severityLevelFor(Severity severity) {
  return switch (severity) {
    Severity.sev1 => SeverityLevel.sev1,
    Severity.sev2 => SeverityLevel.sev2,
    Severity.sev3 => SeverityLevel.sev3,
    Severity.sev4 => SeverityLevel.sev4,
  };
}

String statusLabel(AppLocalizations l10n, IncidentStatus status) {
  return switch (status) {
    IncidentStatus.triggered => l10n.statusTriggered,
    IncidentStatus.investigating => l10n.statusInvestigating,
    IncidentStatus.monitoring => l10n.statusMonitoring,
    IncidentStatus.resolved => l10n.statusResolved,
  };
}

String criticalityLabel(AppLocalizations l10n, ServiceCriticality criticality) {
  return switch (criticality) {
    ServiceCriticality.critical => l10n.criticalityCritical,
    ServiceCriticality.high => l10n.criticalityHigh,
    ServiceCriticality.medium => l10n.criticalityMedium,
    ServiceCriticality.low => l10n.criticalityLow,
  };
}

String cacheAgeLabel(AppLocalizations l10n, DateTime now, DateTime? fetchedAt) {
  if (fetchedAt == null) {
    return l10n.updatedJustNow;
  }
  final age = now.toUtc().difference(fetchedAt.toUtc());
  if (age.inMinutes < 1) {
    return l10n.updatedJustNow;
  }
  if (age.inHours < 1) {
    return l10n.updatedMinutesAgo(age.inMinutes);
  }
  return l10n.updatedHoursAgo(age.inHours);
}

String cachedAgeLabel(AppLocalizations l10n, DateTime now, DateTime fetchedAt) {
  final age = now.toUtc().difference(fetchedAt.toUtc());
  if (age.inMinutes < 1) {
    return l10n.cachedJustNow;
  }
  if (age.inHours < 1) {
    return l10n.cachedAge(l10n.updatedMinutesAgo(age.inMinutes));
  }
  return l10n.cachedAge(l10n.updatedHoursAgo(age.inHours));
}

String catalogFailureTitle(AppLocalizations l10n, CatalogFailureKind failure) {
  return switch (failure) {
    CatalogFailureKind.offline => l10n.offlineTitle,
    CatalogFailureKind.forbidden ||
    CatalogFailureKind.accessRemoved => l10n.forbiddenTitle,
    CatalogFailureKind.notFound => l10n.notFoundTitle,
    CatalogFailureKind.validation => l10n.loadErrorTitle,
    CatalogFailureKind.unknown => l10n.loadErrorTitle,
  };
}

String catalogFailureBody(AppLocalizations l10n, CatalogFailureKind failure) {
  return switch (failure) {
    CatalogFailureKind.offline => l10n.offlineBody,
    CatalogFailureKind.forbidden => l10n.forbiddenBody,
    CatalogFailureKind.accessRemoved => l10n.errorAccessRemoved,
    CatalogFailureKind.notFound => l10n.notFoundBody,
    CatalogFailureKind.validation => l10n.errorValidation,
    CatalogFailureKind.unknown => l10n.loadErrorBody,
  };
}

StateViewType catalogStateType(CatalogFailureKind failure) {
  return switch (failure) {
    CatalogFailureKind.offline => StateViewType.offline,
    CatalogFailureKind.forbidden ||
    CatalogFailureKind.accessRemoved => StateViewType.forbidden,
    _ => StateViewType.error,
  };
}

class CatalogBackRow extends StatelessWidget {
  const CatalogBackRow({required this.label, required this.onTap, super.key});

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

class CatalogFilterPill extends StatelessWidget {
  const CatalogFilterPill({
    required this.label,
    required this.selected,
    required this.onTap,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: label,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AppSizes.minimumTouchTarget,
          ),
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: selected
                  ? AppColors.primary
                  : AppColors.surfaceSolid.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(AppRadii.pill),
              border: Border.all(
                color: selected ? AppColors.primary : AppColors.glassBorder,
              ),
            ),
            child: Text(
              label,
              style: ReliabilityTypography.style(
                size: 14,
                weight: FontWeight.w500,
                color: selected ? AppColors.ink : AppColors.text,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class CatalogInfoRow extends StatelessWidget {
  const CatalogInfoRow({
    required this.label,
    required this.value,
    this.icon,
    this.onTap,
    super.key,
  });

  final String label;
  final String value;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final content = Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        children: [
          if (icon != null) ...[
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary.withValues(alpha: 0.08),
                border: Border.all(
                  color: AppColors.green.withValues(alpha: 0.4),
                ),
              ),
              alignment: Alignment.center,
              child: Icon(
                icon,
                size: AppSizes.iconSmall,
                color: AppColors.primary,
              ),
            ),
            const SizedBox(width: AppSpacing.md),
          ],
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: ReliabilityTypography.style(
                    size: 15,
                    weight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  value,
                  style: ReliabilityTypography.style(
                    size: 13,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
              ],
            ),
          ),
          if (onTap != null)
            const Icon(Icons.chevron_right_rounded, color: AppColors.textMuted),
        ],
      ),
    );
    if (onTap == null) {
      return content;
    }
    return Semantics(
      button: true,
      label: '$label $value',
      child: InkWell(onTap: onTap, child: content),
    );
  }
}
