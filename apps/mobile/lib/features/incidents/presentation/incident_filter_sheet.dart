import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../application/incident_filter_options_controller.dart';
import '../domain/incident_models.dart';
import 'incident_ui.dart';

Future<IncidentListFilter?> showIncidentFilterSheet({
  required BuildContext context,
  required String orgId,
  required IncidentListFilter initialFilter,
}) {
  return showModalBottomSheet<IncidentListFilter>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: (sheetContext) =>
        _IncidentFilterSheet(orgId: orgId, initialFilter: initialFilter),
  );
}

class _IncidentFilterSheet extends ConsumerStatefulWidget {
  const _IncidentFilterSheet({
    required this.orgId,
    required this.initialFilter,
  });

  final String orgId;
  final IncidentListFilter initialFilter;

  @override
  ConsumerState<_IncidentFilterSheet> createState() =>
      _IncidentFilterSheetState();
}

class _IncidentFilterSheetState extends ConsumerState<_IncidentFilterSheet> {
  late List<IncidentStatus> _statuses;
  late List<Severity> _severities;
  late String? _clientId;
  late String? _serviceId;
  bool _autoRefreshRequested = false;

  @override
  void initState() {
    super.initState();
    _statuses = [...widget.initialFilter.statuses];
    _severities = [...widget.initialFilter.severities];
    _clientId = widget.initialFilter.clientId;
    _serviceId = widget.initialFilter.serviceId;
  }

  int get _appliedCount {
    var count = 0;
    if (_statuses.isNotEmpty) {
      count++;
    }
    if (_severities.isNotEmpty) {
      count++;
    }
    if (_clientId != null) {
      count++;
    }
    if (_serviceId != null) {
      count++;
    }
    return count;
  }

  void _toggleStatus(IncidentStatus status) {
    setState(() {
      if (_statuses.contains(status)) {
        _statuses.remove(status);
      } else {
        _statuses.add(status);
        _statuses.sort((a, b) => a.index.compareTo(b.index));
      }
    });
  }

  void _toggleSeverity(Severity severity) {
    setState(() {
      if (_severities.contains(severity)) {
        _severities.remove(severity);
      } else {
        _severities.add(severity);
        _severities.sort((a, b) => a.index.compareTo(b.index));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = FilterOptionsArgs(orgId: widget.orgId);
    final provider = incidentFilterOptionsProvider(args);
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
    final options = state?.options;
    final services = options?.services ?? const <FilterService>[];
    final visibleServices = _clientId == null
        ? services
        : services
              .where((service) => service.clientId == _clientId)
              .toList(growable: false);

    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.md),
        child: GlassSurface(
          solid: true,
          padding: const EdgeInsets.fromLTRB(
            AppSpacing.xl,
            AppSpacing.md,
            AppSpacing.xl,
            AppSpacing.xl,
          ),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Container(
                    width: 44,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppColors.glassBorder,
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                    ),
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.incidentsFilterTitle,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.xs),
                Text(
                  l10n.incidentsFiltersApplied(_appliedCount),
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.incidentsFilterStatus,
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final status in IncidentStatus.values)
                      IncidentPill(
                        label: incidentStatusLabel(l10n, status),
                        selected: _statuses.contains(status),
                        onTap: () => _toggleStatus(status),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.incidentsFilterSeverity,
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    for (final severity in Severity.values)
                      IncidentPill(
                        label: severity.wireName,
                        selected: _severities.contains(severity),
                        onTap: () => _toggleSeverity(severity),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.incidentsFilterClient,
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (state?.failure != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: AppSpacing.sm),
                    child: Text(
                      incidentFailureBody(l10n, state!.failure!),
                      style: ReliabilityTypography.style(
                        size: 13,
                        color: AppColors.mint,
                        tabular: false,
                      ),
                    ),
                  ),
                Wrap(
                  spacing: AppSpacing.sm,
                  runSpacing: AppSpacing.sm,
                  children: [
                    IncidentPill(
                      label: l10n.incidentsFilterAll,
                      selected: _clientId == null,
                      onTap: () => setState(() {
                        _clientId = null;
                      }),
                    ),
                    for (final client
                        in options?.clients ?? const <FilterClient>[])
                      IncidentPill(
                        label: client.name,
                        selected: _clientId == client.id,
                        onTap: () => setState(() {
                          if (_clientId == client.id) {
                            _clientId = null;
                          } else {
                            _clientId = client.id;
                            if (_serviceId != null &&
                                !services.any(
                                  (service) =>
                                      service.id == _serviceId &&
                                      service.clientId == client.id,
                                )) {
                              _serviceId = null;
                            }
                          }
                        }),
                      ),
                  ],
                ),
                const SizedBox(height: AppSpacing.lg),
                Text(
                  l10n.incidentsFilterService,
                  style: ReliabilityTypography.style(
                    size: 14,
                    color: AppColors.textMuted,
                    tabular: false,
                  ),
                ),
                const SizedBox(height: AppSpacing.sm),
                if (options == null && state?.loading == true)
                  Text(
                    l10n.loadingLabel,
                    style: ReliabilityTypography.style(
                      size: 13,
                      color: AppColors.textMuted,
                      tabular: false,
                    ),
                  )
                else if (visibleServices.isEmpty)
                  Text(
                    l10n.declareServiceEmpty,
                    style: ReliabilityTypography.style(
                      size: 13,
                      color: AppColors.textMuted,
                      tabular: false,
                    ),
                  )
                else
                  Wrap(
                    spacing: AppSpacing.sm,
                    runSpacing: AppSpacing.sm,
                    children: [
                      for (final service in visibleServices)
                        IncidentPill(
                          label: service.name,
                          selected: _serviceId == service.id,
                          onTap: () => setState(() {
                            _serviceId = _serviceId == service.id
                                ? null
                                : service.id;
                          }),
                        ),
                    ],
                  ),
                const SizedBox(height: AppSpacing.xl),
                Row(
                  children: [
                    Expanded(
                      child: ReliabilitySecondaryButton(
                        label: l10n.incidentsFilterClear,
                        onPressed: () => setState(() {
                          _statuses = [];
                          _severities = [];
                          _clientId = null;
                          _serviceId = null;
                        }),
                      ),
                    ),
                    const SizedBox(width: AppSpacing.md),
                    Expanded(
                      child: ReliabilityPrimaryButton(
                        label: l10n.incidentsFilterApply,
                        onPressed: () => Navigator.of(context).pop(
                          widget.initialFilter.copyWith(
                            statuses: _statuses,
                            severities: _severities,
                            clientId: _clientId,
                            clearClientId: _clientId == null,
                            serviceId: _serviceId,
                            clearServiceId: _serviceId == null,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
