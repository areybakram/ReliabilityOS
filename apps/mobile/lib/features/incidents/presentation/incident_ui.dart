import 'dart:math' as math;

import 'package:design_system/design_system.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../domain/incident_models.dart';

SeverityLevel incidentSeverityLevel(Severity severity) {
  return switch (severity) {
    Severity.sev1 => SeverityLevel.sev1,
    Severity.sev2 => SeverityLevel.sev2,
    Severity.sev3 => SeverityLevel.sev3,
    Severity.sev4 => SeverityLevel.sev4,
  };
}

String incidentStatusLabel(AppLocalizations l10n, IncidentStatus status) {
  return switch (status) {
    IncidentStatus.triggered => l10n.statusTriggered,
    IncidentStatus.investigating => l10n.statusInvestigating,
    IncidentStatus.monitoring => l10n.statusMonitoring,
    IncidentStatus.resolved => l10n.statusResolved,
  };
}

String responderRoleLabel(AppLocalizations l10n, ResponderRole role) {
  return switch (role) {
    ResponderRole.commander => l10n.responderRoleCommander,
    ResponderRole.responder => l10n.responderRoleResponder,
    ResponderRole.communicator => l10n.responderRoleCommunicator,
  };
}

String alertStatusLabel(AppLocalizations l10n, AlertStatus status) {
  return switch (status) {
    AlertStatus.firing => l10n.alertStatusFiring,
    AlertStatus.resolved => l10n.alertStatusResolved,
  };
}

String incidentFailureTitle(
  AppLocalizations l10n,
  IncidentFailureKind failure,
) {
  return switch (failure) {
    IncidentFailureKind.offline => l10n.offlineTitle,
    IncidentFailureKind.forbidden ||
    IncidentFailureKind.accessRemoved => l10n.forbiddenTitle,
    IncidentFailureKind.notFound => l10n.notFoundTitle,
    IncidentFailureKind.validation => l10n.errorValidation,
    IncidentFailureKind.versionConflict => l10n.incidentVersionConflictTitle,
    IncidentFailureKind.unknown => l10n.loadErrorTitle,
  };
}

String incidentFailureBody(AppLocalizations l10n, IncidentFailureKind failure) {
  return switch (failure) {
    IncidentFailureKind.offline => l10n.offlineBody,
    IncidentFailureKind.forbidden => l10n.forbiddenBody,
    IncidentFailureKind.accessRemoved => l10n.errorAccessRemoved,
    IncidentFailureKind.notFound => l10n.notFoundBody,
    IncidentFailureKind.validation => l10n.errorValidation,
    IncidentFailureKind.versionConflict => l10n.incidentVersionConflictBody,
    IncidentFailureKind.unknown => l10n.loadErrorBody,
  };
}

String incidentFailureActionMessage(
  AppLocalizations l10n,
  IncidentFailureKind failure,
) {
  return switch (failure) {
    IncidentFailureKind.offline => l10n.errorNetwork,
    IncidentFailureKind.forbidden ||
    IncidentFailureKind.accessRemoved => l10n.errorForbidden,
    IncidentFailureKind.notFound => l10n.errorNotFound,
    IncidentFailureKind.validation => l10n.errorValidation,
    IncidentFailureKind.versionConflict => l10n.errorVersionConflict,
    IncidentFailureKind.unknown => l10n.errorUnexpected,
  };
}

StateViewType incidentStateType(IncidentFailureKind failure) {
  return switch (failure) {
    IncidentFailureKind.offline => StateViewType.offline,
    IncidentFailureKind.forbidden ||
    IncidentFailureKind.accessRemoved => StateViewType.forbidden,
    _ => StateViewType.error,
  };
}

String incidentCacheAgeLabel(
  AppLocalizations l10n,
  DateTime now,
  DateTime? fetchedAt,
) {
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

String incidentCachedAgeLabel(
  AppLocalizations l10n,
  DateTime now,
  DateTime fetchedAt,
) {
  final age = now.toUtc().difference(fetchedAt.toUtc());
  if (age.inMinutes < 1) {
    return l10n.cachedJustNow;
  }
  if (age.inHours < 1) {
    return l10n.cachedAge(l10n.updatedMinutesAgo(age.inMinutes));
  }
  return l10n.cachedAge(l10n.updatedHoursAgo(age.inHours));
}

String formatClockTime(DateTime value) {
  final local = value.toLocal();
  final hour = local.hour.toString().padLeft(2, '0');
  final minute = local.minute.toString().padLeft(2, '0');
  return '$hour:$minute';
}

int remainingSeconds({
  required DateTime deadlineAt,
  required DateTime serverNow,
  required DateTime fetchedAt,
  required DateTime now,
}) {
  final baseRemaining = deadlineAt.toUtc().difference(serverNow.toUtc());
  final elapsed = now.toUtc().difference(fetchedAt.toUtc());
  final remaining = baseRemaining - elapsed;
  return remaining.isNegative ? 0 : remaining.inSeconds;
}

String formatRemainingSeconds(int seconds) => _formatSeconds(seconds);

String _formatSeconds(int rawSeconds) {
  final seconds = rawSeconds < 0 ? 0 : rawSeconds;
  final hours = seconds ~/ 3600;
  final minutes = (seconds % 3600) ~/ 60;
  final secs = seconds % 60;
  final mm = minutes.toString().padLeft(2, '0');
  final ss = secs.toString().padLeft(2, '0');
  if (hours > 0) {
    return '${hours.toString().padLeft(2, '0')}:$mm:$ss';
  }
  return '$mm:$ss';
}

String timelineEventTitle(AppLocalizations l10n, TimelineEvent event) {
  return switch (event.type) {
    TimelineEventType.created => l10n.timelineCreated,
    TimelineEventType.alertAdded => l10n.timelineAlertAdded,
    TimelineEventType.acknowledged => l10n.timelineAcknowledged,
    TimelineEventType.assigned => l10n.timelineAssigned(
      event.targetUserName ?? l10n.timelineActorSystem,
    ),
    TimelineEventType.severityChanged => l10n.timelineSeverityChanged(
      event.fromSeverity?.wireName ?? '—',
      event.toSeverity?.wireName ?? '—',
    ),
    TimelineEventType.stateChanged => l10n.timelineStateChanged(
      event.toStatus == null
          ? l10n.timelineActorSystem
          : incidentStatusLabel(l10n, event.toStatus!),
    ),
    TimelineEventType.note => l10n.timelineNote,
    TimelineEventType.resolved => l10n.timelineResolved,
    TimelineEventType.reopened => l10n.timelineReopened,
    TimelineEventType.merged => l10n.timelineMerged,
    TimelineEventType.unknown => l10n.timelineStateChanged('—'),
  };
}

String timelineActorName(AppLocalizations l10n, TimelineEvent event) {
  final name = event.actor.userName;
  if (name != null && name.isNotEmpty) {
    return name;
  }
  return switch (event.actor.type) {
    TimelineActorType.user => l10n.timelineActorSystem,
    TimelineActorType.system => l10n.timelineActorSystem,
    TimelineActorType.provider => l10n.timelineActorProvider,
  };
}

class IncidentBackRow extends StatelessWidget {
  const IncidentBackRow({required this.label, required this.onTap, super.key});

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

class IncidentPill extends StatelessWidget {
  const IncidentPill({
    required this.label,
    required this.selected,
    required this.onTap,
    this.icon,
    super.key,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;
  final IconData? icon;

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
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(
                    icon,
                    size: 16,
                    color: selected ? AppColors.ink : AppColors.text,
                  ),
                  const SizedBox(width: AppSpacing.xs),
                ],
                Text(
                  label,
                  style: ReliabilityTypography.style(
                    size: 14,
                    weight: FontWeight.w500,
                    color: selected ? AppColors.ink : AppColors.text,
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

class IncidentBanner extends StatelessWidget {
  const IncidentBanner({
    required this.message,
    this.title,
    this.icon = Icons.info_outline_rounded,
    super.key,
  });

  final String message;
  final String? title;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      blur: false,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.mint, size: AppSizes.icon),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (title != null) ...[
                  Text(
                    title!,
                    style: ReliabilityTypography.style(
                      size: 15,
                      weight: FontWeight.w500,
                      color: AppColors.mint,
                    ),
                  ),
                  const SizedBox(height: 2),
                ],
                Text(
                  message,
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: title != null ? AppColors.textMuted : AppColors.mint,
                    height: 1.4,
                    tabular: false,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class TargetProgressBar extends StatelessWidget {
  const TargetProgressBar({
    required this.remaining,
    required this.total,
    super.key,
  });

  final int remaining;
  final int total;

  @override
  Widget build(BuildContext context) {
    final fraction = total <= 0 ? 0.0 : (remaining / total).clamp(0.0, 1.0);
    final active = (fraction * 24).round();
    return ExcludeSemantics(
      child: Row(
        children: List.generate(24, (index) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: index == 0 ? 0 : 2),
              child: Container(
                height: 14,
                decoration: BoxDecoration(
                  color: index < active
                      ? AppColors.primary
                      : AppColors.greenForest.withValues(alpha: 0.5),
                  borderRadius: BorderRadius.circular(3),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}

class AlertSeriesChart extends StatelessWidget {
  const AlertSeriesChart({required this.series, super.key});

  final AlertSeries series;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final points = series.points;
    if (points.isEmpty || points.every((point) => point.count == 0)) {
      return Text(
        l10n.alertsChartEmpty,
        style: ReliabilityTypography.style(
          size: 13,
          color: AppColors.textMuted,
          tabular: false,
        ),
      );
    }
    final summary = l10n.alertsChartSummary(
      series.total,
      formatClockTime(series.from),
      formatClockTime(series.to),
    );
    return Semantics(
      label: summary,
      child: ExcludeSemantics(
        child: SizedBox(
          height: 120,
          width: double.infinity,
          child: CustomPaint(painter: _SeriesBarPainter(points: points)),
        ),
      ),
    );
  }
}

class _SeriesBarPainter extends CustomPainter {
  const _SeriesBarPainter({required this.points});

  final List<TimePoint> points;

  @override
  void paint(Canvas canvas, Size size) {
    var maxCount = 1;
    for (final point in points) {
      if (point.count > maxCount) {
        maxCount = point.count;
      }
    }
    final barWidth = math.max(1.0, size.width / points.length - 1);
    final paint = Paint()..color = AppColors.primary;
    final baseline = Paint()
      ..color = AppColors.glassBorder
      ..strokeWidth = 1;
    canvas.drawLine(
      Offset(0, size.height),
      Offset(size.width, size.height),
      baseline,
    );
    for (var i = 0; i < points.length; i++) {
      final height = (points[i].count / maxCount) * (size.height - 4);
      if (height <= 0) {
        continue;
      }
      final left = i * (size.width / points.length);
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromLTWH(left, size.height - height, barWidth, height),
          const Radius.circular(1.5),
        ),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _SeriesBarPainter oldDelegate) {
    return oldDelegate.points != points;
  }
}
