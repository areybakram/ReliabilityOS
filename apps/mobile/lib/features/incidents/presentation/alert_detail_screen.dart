import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../application/incident_related_controllers.dart';
import '../application/incidents_providers.dart';
import '../domain/incident_models.dart';
import 'incident_ui.dart';

class AlertDetailScreen extends ConsumerStatefulWidget {
  const AlertDetailScreen({
    required this.orgId,
    required this.incidentId,
    required this.alertId,
    super.key,
  });

  final String orgId;
  final String incidentId;
  final String alertId;

  @override
  ConsumerState<AlertDetailScreen> createState() => _AlertDetailScreenState();
}

class _AlertDetailScreenState extends ConsumerState<AlertDetailScreen> {
  bool _autoRefreshRequested = false;

  @override
  void didUpdateWidget(covariant AlertDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.alertId != widget.alertId ||
        oldWidget.incidentId != widget.incidentId) {
      _autoRefreshRequested = false;
    }
  }

  Future<void> _openSource(String url) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final opened = await launchUrl(
        Uri.parse(url),
        mode: LaunchMode.externalApplication,
      );
      if (!opened) {
        messenger.showSnackBar(SnackBar(content: Text(l10n.couldNotOpenLink)));
      }
    } on Object {
      messenger.showSnackBar(SnackBar(content: Text(l10n.couldNotOpenLink)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final args = AlertDetailArgs(
      orgId: widget.orgId,
      incidentId: widget.incidentId,
      alertId: widget.alertId,
    );
    final provider = alertDetailProvider(args);
    final asyncState = ref.watch(provider);
    final state = asyncState.value;
    if (state != null &&
        (state.loading || (state.refreshing && state.fromCache)) &&
        !_autoRefreshRequested) {
      _autoRefreshRequested = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref.read(provider.notifier).refresh();
        }
      });
    }
    final detail = state?.detail;
    final now = ref.watch(incidentClockProvider).now();

    return Scaffold(
      backgroundColor: AppColors.black,
      body: GlowBackground(
        child: SafeArea(
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xxxl,
            ),
            children: [
              IncidentBackRow(
                label: l10n.incidentTabAlerts,
                onTap: () => Navigator.of(context).maybePop(),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (asyncState.isLoading && state == null)
                StateView(type: StateViewType.loading, title: l10n.loadingLabel)
              else if (state != null && detail == null && state.failure != null)
                StateView(
                  type: incidentStateType(state.failure!),
                  title: incidentFailureTitle(l10n, state.failure!),
                  message: incidentFailureBody(l10n, state.failure!),
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else if (detail == null || state == null)
                StateView(
                  type: StateViewType.error,
                  title: l10n.loadErrorTitle,
                  message: l10n.loadErrorBody,
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else ...[
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.md,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        color: detail.status == AlertStatus.firing
                            ? AppColors.primary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                        border: Border.all(
                          color: detail.status == AlertStatus.firing
                              ? AppColors.primary
                              : AppColors.glassBorder,
                        ),
                      ),
                      child: Text(
                        alertStatusLabel(l10n, detail.status),
                        style: ReliabilityTypography.style(
                          size: 13,
                          weight: FontWeight.w600,
                          color: detail.status == AlertStatus.firing
                              ? AppColors.ink
                              : AppColors.text,
                        ),
                      ),
                    ),
                    const Spacer(),
                    SeverityBadge(
                      level: incidentSeverityLevel(detail.severity),
                    ),
                    IconButton(
                      tooltip: l10n.refresh,
                      onPressed: state.refreshing
                          ? null
                          : () => ref.read(provider.notifier).refresh(),
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(detail.title, style: theme.textTheme.headlineLarge),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  '${detail.provider}, ${l10n.alertsCountLabel(detail.count)}',
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  state.fetchedAt != null
                      ? (state.fromCache
                            ? incidentCachedAgeLabel(
                                l10n,
                                now,
                                state.fetchedAt!,
                              )
                            : incidentCacheAgeLabel(l10n, now, state.fetchedAt))
                      : l10n.updatedJustNow,
                  style: ReliabilityTypography.style(
                    size: 12,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                GlassSurface(
                  blur: false,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              l10n.alertDetailOccurrences,
                              style: ReliabilityTypography.style(
                                size: 16,
                                weight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            l10n.alertsRange(
                              formatClockTime(detail.occurrences.from),
                              formatClockTime(detail.occurrences.to),
                            ),
                            style: ReliabilityTypography.style(
                              size: 12,
                              color: AppColors.textMuted,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      AlertSeriesChart(series: detail.occurrences),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                GlassSurface(
                  blur: false,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppSpacing.xl,
                    vertical: AppSpacing.sm,
                  ),
                  child: Column(
                    children: [
                      _AlertInfoRow(
                        label: l10n.alertDetailServiceKey,
                        value: detail.serviceKey ?? l10n.alertDetailNoValue,
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailEnvironment,
                        value: detail.environment ?? l10n.alertDetailNoValue,
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailSeverity,
                        value: detail.severity.wireName,
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailProvider,
                        value: detail.provider,
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailStatus,
                        value: alertStatusLabel(l10n, detail.status),
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailDescription,
                        value: detail.description.trim().isEmpty
                            ? l10n.alertDetailNoValue
                            : detail.description,
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailLabels,
                        value: detail.labels.isEmpty
                            ? l10n.alertDetailNoValue
                            : detail.labels.entries
                                  .map((entry) => '${entry.key}=${entry.value}')
                                  .join(', '),
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailExternalId,
                        value: detail.externalId ?? l10n.alertDetailNoValue,
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailStarted,
                        value: detail.startedAt == null
                            ? l10n.alertDetailNoValue
                            : formatClockTime(detail.startedAt!),
                      ),
                      const Divider(height: 1),
                      _AlertInfoRow(
                        label: l10n.alertDetailEnded,
                        value: detail.endedAt == null
                            ? l10n.alertDetailNoValue
                            : formatClockTime(detail.endedAt!),
                      ),
                    ],
                  ),
                ),
                if (detail.sourceUrl != null &&
                    detail.sourceUrl!.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  ReliabilitySecondaryButton(
                    label: l10n.alertDetailOpenSource(detail.provider),
                    icon: Icons.link_rounded,
                    onPressed: () => _openSource(detail.sourceUrl!),
                  ),
                ],
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _AlertInfoRow extends StatelessWidget {
  const _AlertInfoRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: AppSpacing.md),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: ReliabilityTypography.style(
                size: 13,
                color: AppColors.textMuted,
                tabular: false,
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: ReliabilityTypography.style(
                size: 14,
                height: 1.4,
                tabular: false,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
