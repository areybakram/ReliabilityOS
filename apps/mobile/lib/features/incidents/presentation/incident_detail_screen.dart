import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../application/incident_detail_controller.dart';
import '../application/incident_related_controllers.dart';
import '../application/incidents_providers.dart';
import '../domain/incident_models.dart';
import 'incident_action_sheets.dart';
import 'incident_tabs.dart';
import 'incident_ui.dart';

enum _DetailTab { timeline, responders, alerts }

class IncidentDetailScreen extends ConsumerStatefulWidget {
  const IncidentDetailScreen({
    required this.orgId,
    required this.incidentId,
    required this.actor,
    super.key,
  });

  final String orgId;
  final String incidentId;
  final IncidentActor actor;

  @override
  ConsumerState<IncidentDetailScreen> createState() =>
      _IncidentDetailScreenState();
}

class _IncidentDetailScreenState extends ConsumerState<IncidentDetailScreen> {
  _DetailTab _tab = _DetailTab.timeline;
  bool _autoRefreshRequested = false;

  @override
  void didUpdateWidget(covariant IncidentDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.incidentId != widget.incidentId ||
        oldWidget.orgId != widget.orgId ||
        oldWidget.actor.canRespond != widget.actor.canRespond) {
      _autoRefreshRequested = false;
    }
  }

  IncidentDetailArgs get _args => IncidentDetailArgs(
    orgId: widget.orgId,
    incidentId: widget.incidentId,
    actor: widget.actor,
  );

  IncidentScopedArgs get _scopedArgs =>
      IncidentScopedArgs(orgId: widget.orgId, incidentId: widget.incidentId);

  Future<void> _refreshTabs() async {
    await Future.wait([
      ref.read(incidentTimelineProvider(_scopedArgs).notifier).refresh(),
      ref.read(incidentRespondersProvider(_scopedArgs).notifier).refresh(),
      ref.read(incidentAlertsProvider(_scopedArgs).notifier).refresh(),
    ]);
  }

  Future<void> _handleOutcome(IncidentFailureKind? outcome) async {
    if (!mounted) {
      return;
    }
    final l10n = AppLocalizations.of(context);
    if (outcome != null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(incidentFailureActionMessage(l10n, outcome))),
      );
    }
    if (outcome == null || outcome == IncidentFailureKind.versionConflict) {
      await _refreshTabs();
    }
  }

  Future<void> _acknowledge() async {
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .acknowledge();
    await _handleOutcome(outcome);
  }

  Future<void> _retryAck() async {
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .flushPendingAck();
    await _handleOutcome(outcome);
  }

  Future<void> _assign() async {
    final detail = ref.read(incidentDetailProvider(_args)).value?.detail;
    if (detail == null) {
      return;
    }
    final responders =
        ref.read(incidentRespondersProvider(_scopedArgs)).value?.view?.items ??
        const <IncidentResponder>[];
    final userId = await showAssignSheet(
      context: context,
      incidentNumber: detail.number,
      responders: responders,
      actor: widget.actor,
    );
    if (userId == null || !mounted) {
      return;
    }
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .assign(userId);
    await _handleOutcome(outcome);
  }

  Future<void> _changeSeverity() async {
    final detail = ref.read(incidentDetailProvider(_args)).value?.detail;
    if (detail == null) {
      return;
    }
    final severity = await showSeveritySheet(
      context: context,
      current: detail.severity,
    );
    if (severity == null || !mounted) {
      return;
    }
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .changeSeverity(severity);
    await _handleOutcome(outcome);
  }

  Future<void> _addNote() async {
    final note = await showNoteSheet(context: context);
    if (note == null || !mounted) {
      return;
    }
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .addNote(note);
    await _handleOutcome(outcome);
  }

  Future<void> _merge() async {
    final detail = ref.read(incidentDetailProvider(_args)).value?.detail;
    if (detail == null) {
      return;
    }
    final duplicateId = await showMergeSheet(
      context: context,
      orgId: widget.orgId,
      currentIncidentId: widget.incidentId,
      currentIncidentNumber: detail.number,
    );
    if (duplicateId == null || !mounted) {
      return;
    }
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .mergeDuplicate(duplicateId);
    await _handleOutcome(outcome);
  }

  Future<void> _resolve() async {
    final detail = ref.read(incidentDetailProvider(_args)).value?.detail;
    if (detail == null) {
      return;
    }
    final result = await showResolveSheet(
      context: context,
      incidentNumber: detail.number,
    );
    if (result == null || !mounted) {
      return;
    }
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .resolve(note: result.note);
    await _handleOutcome(outcome);
  }

  Future<void> _reopen() async {
    final detail = ref.read(incidentDetailProvider(_args)).value?.detail;
    if (detail == null) {
      return;
    }
    final result = await showReopenSheet(
      context: context,
      incidentNumber: detail.number,
    );
    if (result == null || !mounted) {
      return;
    }
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .reopen(note: result.note);
    await _handleOutcome(outcome);
  }

  Future<void> _openResponderSheet(List<IncidentResponder> responders) async {
    final result = await showResponderSheet(
      context: context,
      responders: responders,
      actor: widget.actor,
    );
    if (result == null || !mounted) {
      return;
    }
    final outcome = await ref
        .read(incidentDetailProvider(_args).notifier)
        .upsertResponder(result.userId, result.role);
    await _handleOutcome(outcome);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final provider = incidentDetailProvider(_args);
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
          bottom: false,
          child: ListView(
            padding: const EdgeInsets.fromLTRB(
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xl,
              AppSpacing.xxxl,
            ),
            children: [
              IncidentBackRow(
                label: l10n.incidentsTitle,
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
                  type: incidentStateType(state.failure!),
                  title: incidentFailureTitle(l10n, state.failure!),
                  message: incidentFailureBody(l10n, state.failure!),
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else if (detail == null || state == null)
                StateView(
                  type: StateViewType.error,
                  title: l10n.incidentLoadErrorTitle,
                  message: l10n.loadErrorBody,
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SeverityBadge(
                      level: incidentSeverityLevel(detail.severity),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(top: 4),
                        child: Text(
                          '${l10n.incidentNumber(detail.number)} ${incidentStatusLabel(l10n, detail.status)}',
                          style: ReliabilityTypography.style(
                            size: 14,
                            color: AppColors.textMuted,
                            tabular: false,
                          ),
                        ),
                      ),
                    ),
                    IconButton(
                      key: const ValueKey('incident-detail-refresh'),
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
                  '${detail.clientName}, ${detail.serviceName}, ${detail.environment}',
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                _StatusSteps(status: detail.status),
                const SizedBox(height: AppSpacing.md),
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
                const SizedBox(height: AppSpacing.md),
                if (state.acknowledging)
                  GlassSurface(
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Row(
                      children: [
                        const SizedBox.square(
                          dimension: 40,
                          child: CircularProgressIndicator(
                            strokeWidth: 3,
                            color: AppColors.primary,
                          ),
                        ),
                        const SizedBox(width: AppSpacing.lg),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                l10n.incidentConfirmingAck,
                                style: ReliabilityTypography.style(
                                  size: 20,
                                  weight: FontWeight.w500,
                                ),
                              ),
                              const SizedBox(height: 2),
                              Text(
                                l10n.incidentConfirmingAckBody,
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
                  )
                else
                  _TargetCard(
                    detail: detail,
                    fetchedAt: state.fetchedAt,
                    now: now,
                  ),
                if (state.pendingAck != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  IncidentBanner(
                    title: l10n.incidentPendingAckTitle,
                    message: l10n.incidentPendingAckBody,
                    icon: Icons.cloud_off_rounded,
                  ),
                  if (widget.actor.canRespond) ...[
                    const SizedBox(height: AppSpacing.sm),
                    ReliabilitySecondaryButton(
                      label: l10n.incidentPendingAckRetry,
                      icon: Icons.refresh_rounded,
                      onPressed: state.acknowledging ? null : _retryAck,
                    ),
                  ],
                ],
                if (state.failure != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  IncidentBanner(
                    message: incidentFailureBody(l10n, state.failure!),
                  ),
                ],
                if (state.conflictCurrent != null) ...[
                  const SizedBox(height: AppSpacing.md),
                  IncidentBanner(
                    title: l10n.incidentVersionConflictTitle,
                    message: l10n.incidentVersionConflictBody,
                  ),
                ],
                if (widget.actor.isObserver) ...[
                  const SizedBox(height: AppSpacing.md),
                  IncidentBanner(
                    message: l10n.incidentObserverViewOnly,
                    icon: Icons.visibility_outlined,
                  ),
                ],
                if (detail.description.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  GlassSurface(
                    blur: false,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.incidentDescriptionLabel,
                          style: ReliabilityTypography.style(
                            size: 15,
                            weight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          detail.description,
                          style: ReliabilityTypography.style(
                            size: 14,
                            color: AppColors.textMuted,
                            height: 1.45,
                            tabular: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: AppSpacing.lg),
                Row(
                  children: [
                    Expanded(
                      child: IncidentPill(
                        label: l10n.incidentTabTimeline,
                        selected: _tab == _DetailTab.timeline,
                        onTap: () => setState(() => _tab = _DetailTab.timeline),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: IncidentPill(
                        label: l10n.incidentTabResponders,
                        selected: _tab == _DetailTab.responders,
                        onTap: () =>
                            setState(() => _tab = _DetailTab.responders),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: IncidentPill(
                        label: l10n.incidentTabAlerts,
                        selected: _tab == _DetailTab.alerts,
                        onTap: () => setState(() => _tab = _DetailTab.alerts),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                switch (_tab) {
                  _DetailTab.timeline => IncidentTimelineTab(
                    orgId: widget.orgId,
                    incidentId: widget.incidentId,
                  ),
                  _DetailTab.responders => IncidentRespondersTab(
                    orgId: widget.orgId,
                    incidentId: widget.incidentId,
                    actor: widget.actor,
                    onAddOrChange: _openResponderSheet,
                  ),
                  _DetailTab.alerts => IncidentAlertsTab(
                    orgId: widget.orgId,
                    incidentId: widget.incidentId,
                    onOpenAlert: (alertId) => context.push(
                      '/app/incidents/${widget.incidentId}/alerts/$alertId',
                    ),
                  ),
                },
              ],
            ],
          ),
        ),
      ),
      bottomNavigationBar:
          widget.actor.canRespond && detail != null && state != null
          ? _IncidentActionDock(
              detail: detail,
              state: state,
              onAcknowledge: _acknowledge,
              onRetryAck: _retryAck,
              onAssign: _assign,
              onChangeSeverity: _changeSeverity,
              onAddNote: _addNote,
              onMerge: _merge,
              onResolve: _resolve,
              onReopen: _reopen,
            )
          : null,
    );
  }
}

class _StatusSteps extends StatelessWidget {
  const _StatusSteps({required this.status});

  final IncidentStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final step in IncidentStatus.values)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(right: AppSpacing.sm),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 4,
                    decoration: BoxDecoration(
                      color: step.index <= status.index
                          ? AppColors.primary
                          : AppColors.greenForest.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                  ),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    incidentStatusLabel(l10n, step),
                    style: ReliabilityTypography.style(
                      size: 12,
                      weight: step == status
                          ? FontWeight.w500
                          : FontWeight.w400,
                      color: step == status
                          ? AppColors.text
                          : AppColors.textMuted,
                      tabular: false,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

class _TargetCard extends StatelessWidget {
  const _TargetCard({
    required this.detail,
    required this.fetchedAt,
    required this.now,
  });

  final IncidentDetail detail;
  final DateTime? fetchedAt;
  final DateTime now;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    if (detail.resolvedAt != null) {
      final met = detail.resolveTarget.met;
      final statusLabel = met == true
          ? l10n.incidentTargetMet
          : (met == false
                ? l10n.incidentTargetMissed
                : l10n.incidentTargetPending);
      final ackBy = detail.acknowledgedByName;
      return GlassSurface(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.primary,
              ),
              alignment: Alignment.center,
              child: const Icon(Icons.check_rounded, color: AppColors.ink),
            ),
            const SizedBox(width: AppSpacing.lg),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.statusResolved,
                    style: ReliabilityTypography.style(
                      size: 20,
                      weight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${ackBy == null ? '' : '${l10n.incidentAckSummary(ackBy)}. '}$statusLabel',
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
      );
    }
    final acknowledged = detail.isAcknowledged;
    final clock = acknowledged ? detail.resolveTarget : detail.ackTarget;
    final label = acknowledged
        ? l10n.incidentToResolve
        : l10n.incidentToAcknowledge;
    final remaining = remainingSeconds(
      deadlineAt: clock.deadlineAt,
      serverNow: detail.serverNow,
      fetchedAt: fetchedAt ?? now,
      now: now,
    );
    final remainingText = formatRemainingSeconds(remaining);
    final targetText = l10n.incidentTargetLabel(clock.targetMinutes);
    return Semantics(
      label: '$remainingText $label, $targetText',
      child: GlassSurface(
        padding: const EdgeInsets.all(AppSpacing.xl),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  remainingText,
                  style: ReliabilityTypography.style(
                    size: 44,
                    weight: FontWeight.w300,
                  ),
                ),
                const Spacer(),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(
                      label,
                      style: ReliabilityTypography.style(
                        size: 14,
                        color: AppColors.textMuted,
                        tabular: false,
                      ),
                    ),
                    Text(
                      targetText,
                      style: ReliabilityTypography.style(
                        size: 13,
                        color: AppColors.textMuted,
                        tabular: false,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            TargetProgressBar(remaining: remaining, total: clock.targetSeconds),
          ],
        ),
      ),
    );
  }
}

class _IncidentActionDock extends StatelessWidget {
  const _IncidentActionDock({
    required this.detail,
    required this.state,
    required this.onAcknowledge,
    required this.onRetryAck,
    required this.onAssign,
    required this.onChangeSeverity,
    required this.onAddNote,
    required this.onMerge,
    required this.onResolve,
    required this.onReopen,
  });

  final IncidentDetail detail;
  final IncidentDetailState state;
  final VoidCallback onAcknowledge;
  final VoidCallback onRetryAck;
  final VoidCallback onAssign;
  final VoidCallback onChangeSeverity;
  final VoidCallback onAddNote;
  final VoidCallback onMerge;
  final VoidCallback onResolve;
  final VoidCallback onReopen;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final busy = state.actionRunning || state.acknowledging;
    final resolved = detail.status == IncidentStatus.resolved;
    final pending = state.pendingAck != null;
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: GlassSurface(
          solid: true,
          padding: const EdgeInsets.all(AppSpacing.lg),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (state.acknowledging)
                ReliabilityPrimaryButton(
                  label: l10n.incidentConfirmingAck,
                  isLoading: true,
                  onPressed: null,
                )
              else if (resolved)
                ReliabilityPrimaryButton(
                  label: l10n.actionReopen,
                  icon: Icons.refresh_rounded,
                  onPressed: busy ? null : onReopen,
                )
              else if (pending)
                ReliabilityPrimaryButton(
                  label: l10n.incidentPendingAckRetry,
                  icon: Icons.refresh_rounded,
                  onPressed: busy ? null : onRetryAck,
                )
              else if (state.canAcknowledge)
                ReliabilityPrimaryButton(
                  label: l10n.incidentAcknowledge,
                  icon: Icons.check_rounded,
                  onPressed: busy ? null : onAcknowledge,
                ),
              if ((!resolved && state.canAcknowledge) ||
                  (resolved && !state.canAcknowledge))
                const SizedBox(height: AppSpacing.sm),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                alignment: WrapAlignment.center,
                children: [
                  if (!resolved)
                    ReliabilitySecondaryButton(
                      label: l10n.actionAssign,
                      icon: Icons.person_add_alt_1_rounded,
                      expand: false,
                      onPressed: busy ? null : onAssign,
                    ),
                  if (!resolved)
                    ReliabilitySecondaryButton(
                      label: l10n.actionChangeSeverity,
                      icon: Icons.tune_rounded,
                      expand: false,
                      onPressed: busy ? null : onChangeSeverity,
                    ),
                  ReliabilitySecondaryButton(
                    label: l10n.actionAddNote,
                    icon: Icons.edit_outlined,
                    expand: false,
                    onPressed: busy ? null : onAddNote,
                  ),
                  if (!resolved)
                    ReliabilitySecondaryButton(
                      label: l10n.actionMerge,
                      icon: Icons.call_merge_rounded,
                      expand: false,
                      onPressed: busy ? null : onMerge,
                    ),
                  if (!resolved)
                    ReliabilitySecondaryButton(
                      label: l10n.actionResolve,
                      icon: Icons.check_rounded,
                      expand: false,
                      onPressed: busy ? null : onResolve,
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
