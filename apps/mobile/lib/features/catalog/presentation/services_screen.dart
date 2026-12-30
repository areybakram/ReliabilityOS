import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../application/catalog_list_controller.dart';
import '../application/catalog_providers.dart';
import '../domain/catalog_models.dart';
import 'catalog_ui.dart';

class ServicesScreen extends ConsumerStatefulWidget {
  const ServicesScreen({required this.orgId, super.key});

  final String orgId;

  @override
  ConsumerState<ServicesScreen> createState() => _ServicesScreenState();
}

class _ServicesScreenState extends ConsumerState<ServicesScreen> {
  final _searchController = TextEditingController();
  ServiceListFilter _filter = const ServiceListFilter();
  String? _autoRefreshKey;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilter(ServiceListFilter next) {
    setState(() {
      _filter = next;
      _autoRefreshKey = null;
    });
  }

  Future<void> _pickClient(List<CatalogClient> clients) async {
    final l10n = AppLocalizations.of(context);
    final selected = await showModalBottomSheet<String?>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (sheetContext) => SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.all(AppSpacing.md),
          child: GlassSurface(
            solid: true,
            padding: const EdgeInsets.all(AppSpacing.xl),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.incidentsFilterClient,
                  style: Theme.of(sheetContext).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.lg),
                if (clients.isEmpty)
                  Text(
                    l10n.servicesNoClients,
                    style: ReliabilityTypography.style(
                      size: 14,
                      color: AppColors.textMuted,
                      tabular: false,
                    ),
                  )
                else
                  Flexible(
                    child: ListView(
                      shrinkWrap: true,
                      children: [
                        _ClientPickRow(
                          label: l10n.servicesFilterAllClients,
                          selected: _filter.clientId == null,
                          onTap: () => Navigator.of(sheetContext).pop(''),
                        ),
                        for (final client in clients)
                          _ClientPickRow(
                            label: client.name,
                            selected: _filter.clientId == client.id,
                            onTap: () =>
                                Navigator.of(sheetContext).pop(client.id),
                          ),
                      ],
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    if (selected == null || !mounted) {
      return;
    }
    if (selected.isEmpty) {
      _applyFilter(_filter.copyWith(clearClientId: true));
    } else {
      _applyFilter(_filter.copyWith(clientId: selected));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final args = CatalogListArgs(orgId: widget.orgId, filter: _filter);
    final asyncState = ref.watch(catalogListProvider(args));
    final state = asyncState.value;
    final provider = catalogListProvider(args);
    final refreshKey = args.hashCode.toString();
    if (state != null &&
        (state.loading || state.refreshing) &&
        _autoRefreshKey != refreshKey) {
      _autoRefreshKey = refreshKey;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) {
          return;
        }
        ref.read(provider.notifier).refresh();
      });
    }

    final result = state?.result;
    final now = ref.watch(catalogClockProvider).now();
    final clients =
        ref.watch(catalogClientsProvider(widget.orgId)).value ??
        const <CatalogClient>[];
    String? selectedClientName;
    for (final client in clients) {
      if (client.id == _filter.clientId) {
        selectedClientName = client.name;
      }
    }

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
              Text(l10n.servicesTitle, style: theme.textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.xs),
              if (result != null)
                Text(
                  l10n.servicesSummary(
                    result.summary.totalServices,
                    result.summary.clientCount,
                  ),
                  style: ReliabilityTypography.style(
                    size: 15,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
              const SizedBox(height: AppSpacing.md),
              Row(
                children: [
                  Expanded(
                    child: Text(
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
                  ),
                  IconButton(
                    key: const ValueKey('services-refresh'),
                    tooltip: l10n.refresh,
                    onPressed: state?.refreshing == true
                        ? null
                        : () => ref.read(provider.notifier).refresh(),
                    icon: const Icon(Icons.refresh_rounded),
                  ),
                ],
              ),
              if (result != null) ...[
                _ServicesSummaryCard(summary: result.summary),
                const SizedBox(height: AppSpacing.lg),
              ],
              TextField(
                controller: _searchController,
                textInputAction: TextInputAction.search,
                decoration: InputDecoration(
                  hintText: l10n.servicesSearchHint,
                  suffixIcon: const Icon(
                    Icons.search_rounded,
                    color: AppColors.textMuted,
                  ),
                ),
                onSubmitted: (value) =>
                    _applyFilter(_filter.copyWith(query: value)),
              ),
              const SizedBox(height: AppSpacing.md),
              Wrap(
                spacing: AppSpacing.sm,
                runSpacing: AppSpacing.sm,
                children: [
                  CatalogFilterPill(
                    label: selectedClientName ?? l10n.servicesFilterAllClients,
                    selected: _filter.clientId == null,
                    onTap: () => _pickClient(clients),
                  ),
                  CatalogFilterPill(
                    label: l10n.servicesFilterCritical,
                    selected: _filter.critical == true,
                    onTap: () => _applyFilter(
                      _filter.copyWith(
                        critical: _filter.critical == true ? null : true,
                        clearCritical: _filter.critical == true,
                      ),
                    ),
                  ),
                  CatalogFilterPill(
                    label: l10n.servicesFilterOpenIncident,
                    selected: _filter.openIncident == true,
                    onTap: () => _applyFilter(
                      _filter.copyWith(
                        openIncident: _filter.openIncident == true
                            ? null
                            : true,
                        clearOpenIncident: _filter.openIncident == true,
                      ),
                    ),
                  ),
                  CatalogFilterPill(
                    label: l10n.servicesFilterArchived,
                    selected: _filter.archived,
                    onTap: () => _applyFilter(
                      _filter.copyWith(archived: !_filter.archived),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: AppSpacing.lg),
              if (state != null && state.failure != null && result != null)
                Padding(
                  padding: const EdgeInsets.only(bottom: AppSpacing.md),
                  child: _CatalogInlineBanner(
                    message: catalogFailureBody(l10n, state.failure!),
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
              else if (result == null && state.failure != null)
                StateView(
                  type: catalogStateType(state.failure!),
                  title: catalogFailureTitle(l10n, state.failure!),
                  message: catalogFailureBody(l10n, state.failure!),
                  actionLabel: l10n.retry,
                  onAction: () => ref.read(provider.notifier).refresh(),
                )
              else if (result == null)
                const SizedBox.shrink()
              else if (result.items.isEmpty)
                StateView(
                  type: StateViewType.empty,
                  title: _filter.hasActiveFilters
                      ? l10n.servicesNoMatchesTitle
                      : l10n.servicesEmptyTitle,
                  message: _filter.hasActiveFilters
                      ? l10n.servicesNoMatchesBody
                      : l10n.servicesEmptyBody,
                )
              else ...[
                for (final service in result.items) ...[
                  _ServiceRow(
                    service: service,
                    onTap: () => context.push('/app/services/${service.id}'),
                  ),
                  const SizedBox(height: AppSpacing.md),
                ],
                if (result.hasMore)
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

class _ClientPickRow extends StatelessWidget {
  const _ClientPickRow({
    required this.label,
    required this.selected,
    required this.onTap,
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
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AppSizes.minimumTouchTarget + 8,
          ),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  label,
                  style: ReliabilityTypography.style(
                    size: 16,
                    weight: FontWeight.w500,
                  ),
                ),
              ),
              if (selected)
                const Icon(Icons.check_rounded, color: AppColors.primary),
            ],
          ),
        ),
      ),
    );
  }
}

class _ServicesSummaryCard extends StatelessWidget {
  const _ServicesSummaryCard({required this.summary});

  final ServiceListSummary summary;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final rows = <(String, int)>[
      (l10n.servicesNoOpenIncident, summary.noOpenIncident),
      (l10n.servicesSev1Open, summary.openCount(Severity.sev1)),
      (l10n.servicesSev2Open, summary.openCount(Severity.sev2)),
      (l10n.servicesSev3Open, summary.openCount(Severity.sev3)),
      (l10n.servicesSev4Open, summary.openCount(Severity.sev4)),
    ];
    return GlassSurface(
      padding: const EdgeInsets.all(AppSpacing.xl),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '${summary.totalServices}',
                style: ReliabilityTypography.style(
                  size: 44,
                  weight: FontWeight.w300,
                ),
              ),
              Text(
                l10n.navServices,
                style: ReliabilityTypography.style(
                  size: 13,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
            ],
          ),
          const SizedBox(width: AppSpacing.xl),
          Expanded(
            child: Column(
              children: [
                for (final row in rows)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            row.$1,
                            style: ReliabilityTypography.style(
                              size: 13,
                              color: AppColors.textMuted,
                              tabular: false,
                            ),
                          ),
                        ),
                        Text(
                          '${row.$2}',
                          style: ReliabilityTypography.style(
                            size: 14,
                            weight: FontWeight.w500,
                          ),
                        ),
                      ],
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

class _ServiceRow extends StatelessWidget {
  const _ServiceRow({required this.service, required this.onTap});

  final ServiceSummary service;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final open = service.openIncident;
    return Semantics(
      button: true,
      label: '${service.name}, ${service.clientName}',
      excludeSemantics: true,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppRadii.card),
        child: GlassSurface(
          blur: false,
          padding: const EdgeInsets.all(AppSpacing.xl),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      service.name,
                      style: ReliabilityTypography.style(
                        size: 17,
                        weight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Text(
                        service.clientName,
                        style: ReliabilityTypography.style(
                          size: 14,
                          color: AppColors.textMuted,
                          tabular: false,
                        ),
                      ),
                    ),
                    const SizedBox(height: AppSpacing.sm),
                    Text(
                      service.environment,
                      style: ReliabilityTypography.style(
                        size: 12,
                        color: AppColors.textMuted,
                        tabular: false,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: AppSpacing.md),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  if (open != null)
                    SeverityBadge(level: severityLevelFor(open.severity)),
                  const SizedBox(height: AppSpacing.xs),
                  Text(
                    open != null
                        ? '${l10n.incidentNumber(open.number)} · ${statusLabel(l10n, open.status)}'
                        : l10n.servicesNoOpenIncident,
                    style: ReliabilityTypography.style(
                      size: 13,
                      color: open != null
                          ? AppColors.primary
                          : AppColors.textMuted,
                      tabular: false,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    criticalityLabel(l10n, service.criticality),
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

class _CatalogInlineBanner extends StatelessWidget {
  const _CatalogInlineBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return GlassSurface(
      blur: false,
      padding: const EdgeInsets.all(AppSpacing.lg),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.info_outline_rounded,
            color: AppColors.mint,
            size: AppSizes.icon,
          ),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Text(
              message,
              style: ReliabilityTypography.style(
                size: 14,
                color: AppColors.mint,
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
