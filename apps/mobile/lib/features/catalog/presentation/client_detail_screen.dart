import 'dart:math' as math;

import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/catalog_providers.dart';
import '../application/client_detail_controller.dart';
import '../domain/catalog_models.dart';
import 'catalog_ui.dart';

class ClientDetailScreen extends ConsumerStatefulWidget {
  const ClientDetailScreen({
    required this.orgId,
    required this.clientId,
    super.key,
  });

  final String orgId;
  final String clientId;

  @override
  ConsumerState<ClientDetailScreen> createState() => _ClientDetailScreenState();
}

class _ClientDetailScreenState extends ConsumerState<ClientDetailScreen> {
  bool _autoRefreshRequested = false;

  @override
  void didUpdateWidget(covariant ClientDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.clientId != widget.clientId ||
        oldWidget.orgId != widget.orgId) {
      _autoRefreshRequested = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final args = ClientDetailArgs(
      orgId: widget.orgId,
      clientId: widget.clientId,
    );
    final provider = clientDetailProvider(args);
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
    final now = ref.watch(catalogClockProvider).now();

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
              CatalogBackRow(
                label: l10n.navServices,
                onTap: () {
                  if (context.canPop()) {
                    context.pop();
                  } else {
                    context.go('/app');
                  }
                },
              ),
              const SizedBox(height: AppSpacing.lg),
              if (asyncState.isLoading && state == null)
                StateView(type: StateViewType.loading, title: l10n.loadingLabel)
              else if (state != null && detail == null && state.failure != null)
                StateView(
                  type: catalogStateType(state.failure!),
                  title: catalogFailureTitle(l10n, state.failure!),
                  message: catalogFailureBody(l10n, state.failure!),
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else if (detail == null)
                StateView(
                  type: StateViewType.error,
                  title: l10n.loadErrorTitle,
                  message: l10n.loadErrorBody,
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            detail.name,
                            style: theme.textTheme.headlineLarge,
                          ),
                          const SizedBox(height: AppSpacing.xs),
                          Text(
                            l10n.clientSummary(
                              detail.projectCount,
                              detail.serviceCount,
                            ),
                            style: ReliabilityTypography.style(
                              size: 15,
                              color: AppColors.textMuted,
                              tabular: false,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      key: const ValueKey('client-detail-refresh'),
                      tooltip: l10n.refresh,
                      onPressed: state?.refreshing == true
                          ? null
                          : () => ref.read(provider.notifier).refresh(),
                      icon: const Icon(Icons.refresh_rounded),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.sm),
                Text(
                  state?.fetchedAt != null
                      ? (state!.fromCache
                            ? cachedAgeLabel(l10n, now, state.fetchedAt!)
                            : cacheAgeLabel(l10n, now, state.fetchedAt))
                      : l10n.updatedJustNow,
                  style: ReliabilityTypography.style(
                    size: 13,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                if (state!.failure != null)
                  Padding(
                    padding: const EdgeInsets.only(top: AppSpacing.md),
                    child: GlassSurface(
                      blur: false,
                      padding: const EdgeInsets.all(AppSpacing.lg),
                      child: Text(
                        catalogFailureBody(l10n, state.failure!),
                        style: ReliabilityTypography.style(
                          size: 14,
                          color: AppColors.mint,
                          height: 1.4,
                          tabular: false,
                        ),
                      ),
                    ),
                  ),
                const SizedBox(height: AppSpacing.lg),
                _TargetsMetCard(detail: detail),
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
                              l10n.clientTargetsTitle,
                              style: ReliabilityTypography.style(
                                size: 17,
                                weight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            l10n.clientTargetsUnit,
                            style: ReliabilityTypography.style(
                              size: 13,
                              color: AppColors.textMuted,
                              tabular: false,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      Row(
                        children: [
                          Expanded(
                            flex: 2,
                            child: Text(
                              l10n.clientSeverityColumn,
                              style: ReliabilityTypography.style(
                                size: 12,
                                color: AppColors.textMuted,
                                tabular: false,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              l10n.clientTargetColumn,
                              textAlign: TextAlign.end,
                              style: ReliabilityTypography.style(
                                size: 12,
                                color: AppColors.textMuted,
                                tabular: false,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Text(
                              l10n.clientResolveColumn,
                              textAlign: TextAlign.end,
                              style: ReliabilityTypography.style(
                                size: 12,
                                color: AppColors.textMuted,
                                tabular: false,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      for (final target
                          in [...detail.targets]..sort(
                            (a, b) =>
                                a.severity.index.compareTo(b.severity.index),
                          ))
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Row(
                            children: [
                              Expanded(
                                flex: 2,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: SeverityBadge(
                                    level: severityLevelFor(target.severity),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  '${target.ackMinutes}',
                                  textAlign: TextAlign.end,
                                  style: ReliabilityTypography.style(size: 15),
                                ),
                              ),
                              Expanded(
                                child: Text(
                                  '${target.resolveMinutes}',
                                  textAlign: TextAlign.end,
                                  style: ReliabilityTypography.style(size: 15),
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                GlassSurface(
                  blur: false,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.clientIncidentsByMonth,
                        style: ReliabilityTypography.style(
                          size: 17,
                          weight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.lg),
                      if (detail.incidentsByMonth.isEmpty)
                        Text(
                          l10n.clientNoIncidentsByMonth,
                          style: ReliabilityTypography.style(
                            size: 14,
                            color: AppColors.textMuted,
                            tabular: false,
                          ),
                        )
                      else
                        _MonthBars(detail: detail),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                GlassSurface(
                  blur: false,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Icon(
                        Icons.description_outlined,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: AppSpacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              l10n.clientReportUnavailableTitle,
                              style: ReliabilityTypography.style(
                                size: 16,
                                weight: FontWeight.w500,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              l10n.clientReportUnavailableBody,
                              style: ReliabilityTypography.style(
                                size: 13,
                                color: AppColors.textMuted,
                                height: 1.4,
                                tabular: false,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _TargetsMetCard extends StatelessWidget {
  const _TargetsMetCard({required this.detail});

  final ClientDetail detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final percent = detail.targetsMet.percent.clamp(0, 100);
    final hasIncidents = detail.targetsMet.total > 0;
    final label = hasIncidents
        ? l10n.clientTargetsMetDetail(
            detail.targetsMet.met,
            detail.targetsMet.total,
          )
        : l10n.clientTargetsMetEmpty;
    return Semantics(
      label: '${l10n.clientTargetsMetTitle}. $label',
      child: GlassSurface(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Row(
          children: [
            SizedBox(
              width: 84,
              height: 84,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.square(
                    dimension: 84,
                    child: CircularProgressIndicator(
                      value: hasIncidents ? percent / 100 : 0,
                      strokeWidth: 8,
                      backgroundColor: AppColors.greenForest.withValues(
                        alpha: 0.5,
                      ),
                      color: AppColors.primary,
                    ),
                  ),
                  Text(
                    hasIncidents ? '$percent%' : '—',
                    style: ReliabilityTypography.style(
                      size: 22,
                      weight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: AppSpacing.xl),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.clientTargetsMetTitle,
                    style: ReliabilityTypography.style(
                      size: 20,
                      weight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    label,
                    style: ReliabilityTypography.style(
                      size: 14,
                      color: AppColors.textMuted,
                      height: 1.4,
                      tabular: false,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _MonthBars extends StatelessWidget {
  const _MonthBars({required this.detail});

  final ClientDetail detail;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final months = detail.incidentsByMonth;
    var maxCount = 1;
    for (final month in months) {
      if (month.count > maxCount) {
        maxCount = month.count;
      }
    }
    final summary = months
        .map((month) => l10n.clientChartSummary(month.month, month.count))
        .join(', ');
    return Semantics(
      label: summary,
      child: ExcludeSemantics(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final month in months)
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      '${month.count}',
                      style: ReliabilityTypography.style(size: 12),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    SizedBox(
                      height: 88,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: FractionallySizedBox(
                          heightFactor: math.max(0.06, month.count / maxCount),
                          child: Container(
                            width: 22,
                            decoration: BoxDecoration(
                              color: AppColors.green,
                              borderRadius: BorderRadius.circular(AppRadii.xs),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.xs),
                    Text(
                      month.month.length >= 7
                          ? month.month.substring(5)
                          : month.month,
                      style: ReliabilityTypography.style(
                        size: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
