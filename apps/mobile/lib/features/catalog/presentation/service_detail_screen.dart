import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../l10n/app_localizations.dart';
import '../application/catalog_providers.dart';
import '../application/service_detail_controller.dart';
import '../domain/catalog_models.dart';
import 'catalog_ui.dart';

class ServiceDetailScreen extends ConsumerStatefulWidget {
  const ServiceDetailScreen({
    required this.orgId,
    required this.serviceId,
    super.key,
  });

  final String orgId;
  final String serviceId;

  @override
  ConsumerState<ServiceDetailScreen> createState() =>
      _ServiceDetailScreenState();
}

class _ServiceDetailScreenState extends ConsumerState<ServiceDetailScreen> {
  bool _autoRefreshRequested = false;

  @override
  void didUpdateWidget(covariant ServiceDetailScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.serviceId != widget.serviceId ||
        oldWidget.orgId != widget.orgId) {
      _autoRefreshRequested = false;
    }
  }

  Future<void> _openLink(String url) async {
    final l10n = AppLocalizations.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final uri = Uri.parse(url);
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);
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
    final args = ServiceDetailArgs(
      orgId: widget.orgId,
      serviceId: widget.serviceId,
    );
    final provider = serviceDetailProvider(args);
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
                            '${detail.clientName}, ${detail.environment}, ${criticalityLabel(l10n, detail.criticality)}',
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
                      key: const ValueKey('service-detail-refresh'),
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
                if (detail.description != null &&
                    detail.description!.trim().isNotEmpty) ...[
                  const SizedBox(height: AppSpacing.lg),
                  GlassSurface(
                    blur: false,
                    padding: const EdgeInsets.all(AppSpacing.xl),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.serviceDescriptionTitle,
                          style: ReliabilityTypography.style(
                            size: 16,
                            weight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.sm),
                        Text(
                          detail.description!,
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
                              l10n.serviceDependenciesTitle,
                              style: ReliabilityTypography.style(
                                size: 17,
                                weight: FontWeight.w500,
                              ),
                            ),
                          ),
                          Text(
                            l10n.serviceDependenciesInfo,
                            style: ReliabilityTypography.style(
                              size: 13,
                              color: AppColors.textMuted,
                              tabular: false,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (detail.dependencies.isEmpty)
                        Text(
                          l10n.serviceNoDependencies,
                          style: ReliabilityTypography.style(
                            size: 14,
                            color: AppColors.textMuted,
                            tabular: false,
                          ),
                        )
                      else
                        for (final direction in DependencyDirection.values)
                          if (detail.dependencies.any(
                            (item) => item.direction == direction,
                          )) ...[
                            Text(
                              direction == DependencyDirection.dependsOn
                                  ? l10n.serviceDependsOn
                                  : l10n.serviceDependedBy,
                              style: ReliabilityTypography.style(
                                size: 13,
                                color: AppColors.textMuted,
                                tabular: false,
                              ),
                            ),
                            const SizedBox(height: AppSpacing.sm),
                            Wrap(
                              spacing: AppSpacing.sm,
                              runSpacing: AppSpacing.sm,
                              children: [
                                for (final dependency in detail.dependencies)
                                  if (dependency.direction == direction)
                                    CatalogFilterPill(
                                      label: dependency.name,
                                      selected:
                                          direction ==
                                          DependencyDirection.dependsOn,
                                      onTap: () => context.push(
                                        '/app/services/${dependency.id}',
                                      ),
                                    ),
                              ],
                            ),
                            const SizedBox(height: AppSpacing.md),
                          ],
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
                      CatalogInfoRow(
                        label: l10n.serviceOwnerLabel,
                        value: detail.ownerTeam ?? l10n.serviceNoOwner,
                        icon: Icons.person_outline_rounded,
                      ),
                      const Divider(height: 1),
                      CatalogInfoRow(
                        label: l10n.serviceProjectLabel,
                        value: detail.projectName,
                        icon: Icons.folder_outlined,
                      ),
                      const Divider(height: 1),
                      CatalogInfoRow(
                        label: l10n.serviceCriticalityLabel,
                        value:
                            '${criticalityLabel(l10n, detail.criticality)}, ${detail.environment}',
                        icon: Icons.tune_rounded,
                      ),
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
                      if (detail.links.repository == null &&
                          detail.links.dashboard == null &&
                          detail.links.runbook == null)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                            vertical: AppSpacing.md,
                          ),
                          child: Text(
                            l10n.serviceNoLinks,
                            style: ReliabilityTypography.style(
                              size: 14,
                              color: AppColors.textMuted,
                              tabular: false,
                            ),
                          ),
                        ),
                      if (detail.links.runbook != null)
                        CatalogInfoRow(
                          label: l10n.serviceLinkRunbook,
                          value: detail.links.runbook!,
                          icon: Icons.menu_book_outlined,
                          onTap: () => _openLink(detail.links.runbook!),
                        ),
                      if (detail.links.dashboard != null) ...[
                        if (detail.links.runbook != null)
                          const Divider(height: 1),
                        CatalogInfoRow(
                          label: l10n.serviceLinkDashboard,
                          value: detail.links.dashboard!,
                          icon: Icons.show_chart_rounded,
                          onTap: () => _openLink(detail.links.dashboard!),
                        ),
                      ],
                      if (detail.links.repository != null) ...[
                        if (detail.links.runbook != null ||
                            detail.links.dashboard != null)
                          const Divider(height: 1),
                        CatalogInfoRow(
                          label: l10n.serviceLinkRepository,
                          value: detail.links.repository!,
                          icon: Icons.link_rounded,
                          onTap: () => _openLink(detail.links.repository!),
                        ),
                      ],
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
                        l10n.serviceEscalationTitle,
                        style: ReliabilityTypography.style(
                          size: 17,
                          weight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      Text(
                        detail.escalationPolicyName ??
                            l10n.serviceNoEscalationPolicy,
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
                const SizedBox(height: AppSpacing.lg),
                GlassSurface(
                  blur: false,
                  padding: const EdgeInsets.all(AppSpacing.xl),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        l10n.serviceOpenIncidentsTitle,
                        style: ReliabilityTypography.style(
                          size: 17,
                          weight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: AppSpacing.md),
                      if (detail.openIncidents.isEmpty)
                        Text(
                          l10n.serviceNoOpenIncidents,
                          style: ReliabilityTypography.style(
                            size: 14,
                            color: AppColors.textMuted,
                            tabular: false,
                          ),
                        )
                      else
                        for (final incident in detail.openIncidents)
                          Padding(
                            padding: const EdgeInsets.only(
                              bottom: AppSpacing.sm,
                            ),
                            child: Semantics(
                              button: true,
                              label: incident.title,
                              child: InkWell(
                                onTap: () => context.push(
                                  '/app/incidents/${incident.id}',
                                ),
                                borderRadius: BorderRadius.circular(
                                  AppRadii.md,
                                ),
                                child: Row(
                                  children: [
                                    SeverityBadge(
                                      level: severityLevelFor(
                                        incident.severity,
                                      ),
                                    ),
                                    const SizedBox(width: AppSpacing.md),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            incident.title,
                                            style: ReliabilityTypography.style(
                                              size: 15,
                                              weight: FontWeight.w500,
                                            ),
                                          ),
                                          Text(
                                            '${l10n.incidentNumber(incident.number)} · ${statusLabel(l10n, incident.status)}',
                                            style: ReliabilityTypography.style(
                                              size: 13,
                                              color: AppColors.textMuted,
                                              tabular: false,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.chevron_right_rounded,
                                      color: AppColors.textMuted,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                    ],
                  ),
                ),
                const SizedBox(height: AppSpacing.lg),
                ReliabilitySecondaryButton(
                  label: detail.clientName,
                  icon: Icons.business_outlined,
                  onPressed: () =>
                      context.push('/app/clients/${detail.clientId}'),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
