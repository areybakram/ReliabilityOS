import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../l10n/app_localizations.dart';
import '../application/incident_related_controllers.dart';
import '../application/incidents_providers.dart';
import '../domain/incident_models.dart';
import 'incident_ui.dart';

class IncidentTimelineTab extends ConsumerStatefulWidget {
  const IncidentTimelineTab({
    required this.orgId,
    required this.incidentId,
    super.key,
  });

  final String orgId;
  final String incidentId;

  @override
  ConsumerState<IncidentTimelineTab> createState() =>
      _IncidentTimelineTabState();
}

class _IncidentTimelineTabState extends ConsumerState<IncidentTimelineTab> {
  bool _autoRefreshRequested = false;

  @override
  void didUpdateWidget(covariant IncidentTimelineTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.incidentId != widget.incidentId ||
        oldWidget.orgId != widget.orgId) {
      _autoRefreshRequested = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = IncidentScopedArgs(
      orgId: widget.orgId,
      incidentId: widget.incidentId,
    );
    final provider = incidentTimelineProvider(args);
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
    final page = state?.page;
    final now = ref.watch(incidentClockProvider).now();

    if (asyncState.isLoading && state == null) {
      return StateView(type: StateViewType.loading, title: l10n.loadingLabel);
    }
    if (state != null && page == null && state.failure != null) {
      return StateView(
        type: incidentStateType(state.failure!),
        title: incidentFailureTitle(l10n, state.failure!),
        message: incidentFailureBody(l10n, state.failure!),
        actionLabel: l10n.retry,
        onAction: () => ref.read(provider.notifier).refresh(),
      );
    }
    if (page == null) {
      return StateView(
        type: StateViewType.error,
        title: l10n.loadErrorTitle,
        message: l10n.loadErrorBody,
        actionLabel: l10n.retry,
        onAction: () => ref.read(provider.notifier).refresh(),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (state!.fetchedAt != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.sm),
            child: Text(
              state.fromCache
                  ? incidentCachedAgeLabel(l10n, now, state.fetchedAt!)
                  : incidentCacheAgeLabel(l10n, now, state.fetchedAt),
              style: ReliabilityTypography.style(
                size: 12,
                color: AppColors.textMuted,
                tabular: false,
              ),
            ),
          ),
        if (state.failure != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: IncidentBanner(
              message: incidentFailureBody(l10n, state.failure!),
            ),
          ),
        if (page.items.isEmpty)
          StateView(type: StateViewType.empty, title: l10n.timelineEmpty)
        else
          GlassSurface(
            blur: false,
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              children: [
                for (var index = 0; index < page.items.length; index++)
                  _TimelineRow(
                    event: page.items[index],
                    isLast: index == page.items.length - 1,
                  ),
              ],
            ),
          ),
        if (page.hasMore) ...[
          const SizedBox(height: AppSpacing.md),
          ReliabilitySecondaryButton(
            label: l10n.loadMore,
            onPressed: state.loadingMore
                ? null
                : () => ref.read(provider.notifier).loadMore(),
          ),
        ],
      ],
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({required this.event, required this.isLast});

  final TimelineEvent event;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final title = timelineEventTitle(l10n, event);
    final actor = timelineActorName(l10n, event);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            const SizedBox(height: 6),
            Container(
              width: 10,
              height: 10,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
            ),
            if (!isLast)
              Container(
                width: 1.5,
                height: event.note == null ? 64 : 88,
                color: AppColors.greenForest.withValues(alpha: 0.6),
              ),
          ],
        ),
        const SizedBox(width: AppSpacing.md),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(bottom: isLast ? AppSpacing.sm : 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: ReliabilityTypography.style(
                    size: 15,
                    weight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${formatClockTime(event.createdAt)} · $actor',
                  style: ReliabilityTypography.style(
                    size: 13,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                if (event.note != null && event.note!.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    event.note!,
                    style: ReliabilityTypography.style(
                      size: 14,
                      color: AppColors.textMuted,
                      height: 1.4,
                      tabular: false,
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class IncidentRespondersTab extends ConsumerStatefulWidget {
  const IncidentRespondersTab({
    required this.orgId,
    required this.incidentId,
    required this.actor,
    required this.onAddOrChange,
    super.key,
  });

  final String orgId;
  final String incidentId;
  final IncidentActor actor;
  final void Function(List<IncidentResponder> responders) onAddOrChange;

  @override
  ConsumerState<IncidentRespondersTab> createState() =>
      _IncidentRespondersTabState();
}

class _IncidentRespondersTabState extends ConsumerState<IncidentRespondersTab> {
  bool _autoRefreshRequested = false;

  @override
  void didUpdateWidget(covariant IncidentRespondersTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.incidentId != widget.incidentId ||
        oldWidget.orgId != widget.orgId) {
      _autoRefreshRequested = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = IncidentScopedArgs(
      orgId: widget.orgId,
      incidentId: widget.incidentId,
    );
    final provider = incidentRespondersProvider(args);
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
    final view = state?.view;
    if (asyncState.isLoading && state == null) {
      return StateView(type: StateViewType.loading, title: l10n.loadingLabel);
    }
    if (state != null && view == null && state.failure != null) {
      return StateView(
        type: incidentStateType(state.failure!),
        title: incidentFailureTitle(l10n, state.failure!),
        message: incidentFailureBody(l10n, state.failure!),
        actionLabel: l10n.retry,
        onAction: () => ref.read(provider.notifier).refresh(),
      );
    }
    if (view == null) {
      return StateView(
        type: StateViewType.error,
        title: l10n.loadErrorTitle,
        message: l10n.loadErrorBody,
        actionLabel: l10n.retry,
        onAction: () => ref.read(provider.notifier).refresh(),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (state!.failure != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: IncidentBanner(
              message: incidentFailureBody(l10n, state.failure!),
            ),
          ),
        if (view.items.isEmpty)
          StateView(type: StateViewType.empty, title: l10n.respondersEmpty)
        else
          GlassSurface(
            blur: false,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              children: [
                for (var index = 0; index < view.items.length; index++) ...[
                  if (index > 0) const Divider(height: 1),
                  _ResponderRow(
                    responder: view.items[index],
                    isYou: view.items[index].userId == widget.actor.userId,
                  ),
                ],
              ],
            ),
          ),
        if (widget.actor.canRespond) ...[
          const SizedBox(height: AppSpacing.lg),
          ReliabilityPrimaryButton(
            label: l10n.respondersAddOrChange,
            icon: Icons.add_rounded,
            onPressed: () => widget.onAddOrChange(view.items),
          ),
        ],
      ],
    );
  }
}

class _ResponderRow extends StatelessWidget {
  const _ResponderRow({required this.responder, required this.isYou});

  final IncidentResponder responder;
  final bool isYou;

  String get _initials {
    final words = responder.fullName
        .trim()
        .split(RegExp(r'\s+'))
        .where((word) => word.isNotEmpty)
        .toList();
    if (words.isEmpty) {
      return '?';
    }
    if (words.length == 1) {
      final word = words.first;
      return word.substring(0, word.length >= 2 ? 2 : 1).toUpperCase();
    }
    return (words.first[0] + words[1][0]).toUpperCase();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.lg,
        vertical: AppSpacing.md,
      ),
      child: Row(
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.greenForest.withValues(alpha: 0.6),
              border: Border.all(color: AppColors.green.withValues(alpha: 0.5)),
            ),
            alignment: Alignment.center,
            child: Text(
              _initials,
              style: ReliabilityTypography.style(
                size: 13,
                weight: FontWeight.w600,
              ),
            ),
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  responder.fullName,
                  style: ReliabilityTypography.style(
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ),
                Text(
                  '${responderRoleLabel(l10n, responder.role)}, ${l10n.respondersJoined(formatClockTime(responder.joinedAt))}',
                  style: ReliabilityTypography.style(
                    size: 13,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.md,
              vertical: 5,
            ),
            decoration: BoxDecoration(
              color: isYou ? AppColors.primary : Colors.transparent,
              borderRadius: BorderRadius.circular(AppRadii.pill),
              border: Border.all(
                color: isYou ? AppColors.primary : AppColors.glassBorder,
              ),
            ),
            child: Text(
              isYou
                  ? l10n.respondersYou
                  : responderRoleLabel(l10n, responder.role),
              style: ReliabilityTypography.style(
                size: 12,
                weight: FontWeight.w500,
                color: isYou ? AppColors.ink : AppColors.text,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class IncidentAlertsTab extends ConsumerStatefulWidget {
  const IncidentAlertsTab({
    required this.orgId,
    required this.incidentId,
    required this.onOpenAlert,
    super.key,
  });

  final String orgId;
  final String incidentId;
  final void Function(String alertId) onOpenAlert;

  @override
  ConsumerState<IncidentAlertsTab> createState() => _IncidentAlertsTabState();
}

class _IncidentAlertsTabState extends ConsumerState<IncidentAlertsTab> {
  bool _autoRefreshRequested = false;

  @override
  void didUpdateWidget(covariant IncidentAlertsTab oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.incidentId != widget.incidentId ||
        oldWidget.orgId != widget.orgId) {
      _autoRefreshRequested = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = IncidentScopedArgs(
      orgId: widget.orgId,
      incidentId: widget.incidentId,
    );
    final provider = incidentAlertsProvider(args);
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
    final page = state?.page;
    final series = state?.series;
    if (asyncState.isLoading && state == null) {
      return StateView(type: StateViewType.loading, title: l10n.loadingLabel);
    }
    if (state != null && page == null && state.failure != null) {
      return StateView(
        type: incidentStateType(state.failure!),
        title: incidentFailureTitle(l10n, state.failure!),
        message: incidentFailureBody(l10n, state.failure!),
        actionLabel: l10n.retry,
        onAction: () => ref.read(provider.notifier).refresh(),
      );
    }
    if (page == null) {
      return StateView(
        type: StateViewType.error,
        title: l10n.loadErrorTitle,
        message: l10n.loadErrorBody,
        actionLabel: l10n.retry,
        onAction: () => ref.read(provider.notifier).refresh(),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (state!.failure != null)
          Padding(
            padding: const EdgeInsets.only(bottom: AppSpacing.md),
            child: IncidentBanner(
              message: incidentFailureBody(l10n, state.failure!),
            ),
          ),
        if (series != null) ...[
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
                        l10n.alertsOccurrencesTitle(page.items.length),
                        style: ReliabilityTypography.style(
                          size: 16,
                          weight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Text(
                      l10n.alertsRange(
                        formatClockTime(series.from),
                        formatClockTime(series.to),
                      ),
                      style: ReliabilityTypography.style(
                        size: 12,
                        color: AppColors.textMuted,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.md),
                AlertSeriesChart(series: series),
              ],
            ),
          ),
          const SizedBox(height: AppSpacing.lg),
        ],
        if (page.items.isEmpty)
          StateView(
            type: StateViewType.empty,
            title: l10n.alertsEmptyTitle,
            message: l10n.alertsEmptyBody,
          )
        else
          GlassSurface(
            blur: false,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              children: [
                for (var index = 0; index < page.items.length; index++) ...[
                  if (index > 0) const Divider(height: 1),
                  _AlertRow(
                    alert: page.items[index],
                    onTap: () => widget.onOpenAlert(page.items[index].id),
                  ),
                ],
              ],
            ),
          ),
        if (page.hasMore) ...[
          const SizedBox(height: AppSpacing.md),
          ReliabilitySecondaryButton(
            label: l10n.loadMore,
            onPressed: state.loadingMore
                ? null
                : () => ref.read(provider.notifier).loadMore(),
          ),
        ],
      ],
    );
  }
}

class _AlertRow extends StatelessWidget {
  const _AlertRow({required this.alert, required this.onTap});

  final LinkedAlert alert;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: alert.title,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.md,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      alert.title,
                      style: ReliabilityTypography.style(
                        size: 15,
                        weight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.md),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: AppSpacing.md,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: alert.status == AlertStatus.firing
                          ? AppColors.primary
                          : Colors.transparent,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      border: Border.all(
                        color: alert.status == AlertStatus.firing
                            ? AppColors.primary
                            : AppColors.glassBorder,
                      ),
                    ),
                    child: Text(
                      alertStatusLabel(l10n, alert.status),
                      style: ReliabilityTypography.style(
                        size: 12,
                        weight: FontWeight.w500,
                        color: alert.status == AlertStatus.firing
                            ? AppColors.ink
                            : AppColors.text,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Row(
                children: [
                  SeverityBadge(level: incidentSeverityLevel(alert.severity)),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: Text(
                      '${alert.provider}, ${l10n.alertsLastAt(formatClockTime(alert.lastAt))}',
                      style: ReliabilityTypography.style(
                        size: 13,
                        color: AppColors.textMuted,
                        tabular: false,
                      ),
                    ),
                  ),
                  Text(
                    l10n.alertsCountLabel(alert.count),
                    style: ReliabilityTypography.style(
                      size: 13,
                      color: AppColors.textMuted,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
