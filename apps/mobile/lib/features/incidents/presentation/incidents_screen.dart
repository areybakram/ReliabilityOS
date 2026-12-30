import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../application/incident_list_controller.dart';
import '../application/incidents_providers.dart';
import '../domain/incident_models.dart';
import 'incident_filter_sheet.dart';
import 'incident_ui.dart';

class IncidentsScreen extends ConsumerStatefulWidget {
  const IncidentsScreen({required this.actor, super.key});

  final IncidentActor actor;

  @override
  ConsumerState<IncidentsScreen> createState() => _IncidentsScreenState();
}

class _IncidentsScreenState extends ConsumerState<IncidentsScreen> {
  final _searchController = TextEditingController();
  IncidentListFilter _filter = const IncidentListFilter(
    statuses: [
      IncidentStatus.triggered,
      IncidentStatus.investigating,
      IncidentStatus.monitoring,
    ],
  );
  String? _autoRefreshKey;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  bool get _isResolvedTab =>
      _filter.statuses.length == 1 &&
      _filter.statuses.first == IncidentStatus.resolved;

  void _applyFilter(IncidentListFilter next) {
    setState(() {
      _filter = next;
      _autoRefreshKey = null;
    });
  }

  void _selectTab({required bool resolved}) {
    _applyFilter(
      _filter.copyWith(
        statuses: resolved
            ? const [IncidentStatus.resolved]
            : const [
                IncidentStatus.triggered,
                IncidentStatus.investigating,
                IncidentStatus.monitoring,
              ],
      ),
    );
  }

  Future<void> _openFilters() async {
    final next = await showIncidentFilterSheet(
      context: context,
      orgId: widget.actor.orgId,
      initialFilter: _filter,
    );
    if (next != null && mounted) {
      _applyFilter(next);
    }
  }

  void _setQuery(String value) {
    _applyFilter(_filter.copyWith(query: value));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final args = IncidentListArgs(orgId: widget.actor.orgId, filter: _filter);
    final provider = incidentListProvider(args);
    final asyncState = ref.watch(provider);
    final state = asyncState.value;
    final refreshKey = args.hashCode.toString();
    if (state != null &&
        (state.loading || (state.refreshing && state.fromCache)) &&
        _autoRefreshKey != refreshKey) {
      _autoRefreshKey = refreshKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        ref.read(provider.notifier).refresh();
      });
    }
    final page = state?.page;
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
              120,
            ),
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.incidentsTitle,
                          style: theme.textTheme.headlineLarge,
                        ),
                        const SizedBox(height: AppSpacing.xs),
                        Text(
                          state?.fetchedAt != null
                              ? (state!.fromCache
                                    ? incidentCachedAgeLabel(
                                        l10n,
                                        now,
                                        state.fetchedAt!,
                                      )
                                    : incidentCacheAgeLabel(
                                        l10n,
                                        now,
                                        state.fetchedAt,
                                      ))
                              : l10n.updatedJustNow,
                          style: ReliabilityTypography.style(
                            size: 14,
                            color: AppColors.textMuted,
                            tabular: false,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    key: const ValueKey('incidents-refresh'),
                    tooltip: l10n.refresh,
                    onPressed: state?.refreshing == true
                        ? null
                        : () => ref.read(provider.notifier).refresh(),
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                  if (widget.actor.canDeclare)
                    Semantics(
                      button: true,
                      label: l10n.declareLink,
                      child: IconButton.filled(
                        key: const ValueKey('declare-incident'),
                        tooltip: l10n.declareLink,
                        onPressed: () => context.push('/app/declare-incident'),
                        style: IconButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.ink,
                          minimumSize: const Size.square(
                            AppSizes.minimumTouchTarget,
                          ),
                        ),
                        icon: const Icon(Icons.add_rounded),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.incidentsSearchHint,
                  suffixIcon: IconButton(
                    tooltip: l10n.incidentsSearchHint,
                    onPressed: () => _setQuery(_searchController.text),
                    icon: const Icon(
                      Icons.search_rounded,
                      color: AppColors.textMuted,
                    ),
                  ),
                ),
                onSubmitted: _setQuery,
              ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: IncidentPill(
                      label: l10n.incidentsTabActive,
                      selected: !_isResolvedTab,
                      onTap: () => _selectTab(resolved: false),
                    ),
                  ),
                  const SizedBox(width: AppSpacing.sm),
                  Expanded(
                    child: IncidentPill(
                      label: l10n.incidentsTabResolved,
                      selected: _isResolvedTab,
                      onTap: () => _selectTab(resolved: true),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  children: [
                    _FilterChipButton(
                      label: l10n.incidentsFilterSeverity,
                      onTap: _openFilters,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChipButton(
                      label: l10n.incidentsFilterService,
                      onTap: _openFilters,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChipButton(
                      label: l10n.incidentsFilterClient,
                      onTap: _openFilters,
                    ),
                    const SizedBox(width: AppSpacing.sm),
                    _FilterChipButton(
                      label: l10n.incidentsFilterStatus,
                      onTap: _openFilters,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              if (state?.failure != null && page != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: IncidentBanner(
                    message: incidentFailureBody(l10n, state!.failure!),
                  ),
                ),
              if (asyncState.isLoading && state == null)
                StateView(type: StateViewType.loading, title: l10n.loadingLabel)
              else if (state == null)
                StateView(
                  type: StateViewType.error,
                  title: l10n.loadErrorTitle,
                  message: l10n.loadErrorBody,
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else if (page == null && state.failure != null)
                StateView(
                  type: incidentStateType(state.failure!),
                  title: incidentFailureTitle(l10n, state.failure!),
                  message: incidentFailureBody(l10n, state.failure!),
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else if (page == null)
                const SizedBox.shrink()
              else if (page.items.isEmpty)
                StateView(
                  type: StateViewType.empty,
                  title: _isResolvedTab
                      ? l10n.incidentsEmptyResolvedTitle
                      : (_filter.query.trim().isNotEmpty ||
                                _filter.severities.isNotEmpty ||
                                _filter.clientId != null ||
                                _filter.serviceId != null
                            ? l10n.incidentsEmptyTitle
                            : l10n.incidentsEmptyActiveTitle),
                  message: _isResolvedTab
                      ? l10n.incidentsEmptyResolvedBody
                      : (_filter.query.trim().isNotEmpty ||
                                _filter.severities.isNotEmpty ||
                                _filter.clientId != null ||
                                _filter.serviceId != null
                            ? l10n.incidentsEmptyBody
                            : l10n.incidentsEmptyActiveBody),
                )
              else ...[
                for (final incident in page.items) ...[
                  _IncidentRow(
                    incident: incident,
                    onTap: () => context.push('/app/incidents/${incident.id}'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (page.hasMore)
                  ReliabilitySecondaryButton(
                    label: l10n.loadMore,
                    onPressed: state.loadingMore
                        ? null
                        : () => ref.read(provider.notifier).loadMore(),
                  ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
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
            decoration: BoxDecoration(
              color: AppColors.surfaceSolid.withValues(alpha: 0.7),
              borderRadius: BorderRadius.circular(AppRadii.pill),
              border: Border.all(color: AppColors.glassBorder),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  style: ReliabilityTypography.style(
                    size: 14,
                    weight: FontWeight.w500,
                  ),
                ),
                const SizedBox(width: AppSpacing.xs),
                const Icon(
                  Icons.expand_more_rounded,
                  size: 16,
                  color: AppColors.textMuted,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _IncidentRow extends StatelessWidget {
  const _IncidentRow({required this.incident, required this.onTap});

  final IncidentSummary incident;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      label: '${incident.title}, ${incident.severity.wireName}',
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: GlassSurface(
          blur: false,
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SeverityBadge(
                    level: incidentSeverityLevel(incident.severity),
                  ),
                  const Spacer(),
                  Text(
                    '${l10n.incidentNumber(incident.number)} ${incidentStatusLabel(l10n, incident.status)}',
                    style: ReliabilityTypography.style(
                      size: 13,
                      color: AppColors.textMuted,
                      tabular: false,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                incident.title,
                style: ReliabilityTypography.style(
                  size: 18,
                  weight: FontWeight.w500,
                ),
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                '${incident.clientName}, ${incident.serviceName}',
                style: ReliabilityTypography.style(
                  size: 14,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      incident.isAcknowledged
                          ? l10n.incidentAcknowledgedBy(
                              incident.acknowledgedByName ??
                                  l10n.timelineActorSystem,
                            )
                          : '${formatClockTime(incident.createdAt)} · ${incident.environment}',
                      style: ReliabilityTypography.style(
                        size: 13,
                        color: incident.isAcknowledged
                            ? AppColors.primary
                            : AppColors.textMuted,
                        tabular: false,
                      ),
                    ),
                  ),
                  if (incident.assigneeName != null)
                    Text(
                      incident.assigneeName!,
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
        ),
      ),
    );
  }
}
