import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../application/incident_filter_options_controller.dart';
import '../application/incident_related_controllers.dart';
import '../application/incidents_providers.dart';
import '../domain/incident_models.dart';
import 'incident_ui.dart';

class DeclareIncidentScreen extends ConsumerStatefulWidget {
  const DeclareIncidentScreen({required this.actor, super.key});

  final IncidentActor actor;

  @override
  ConsumerState<DeclareIncidentScreen> createState() =>
      _DeclareIncidentScreenState();
}

class _DeclareIncidentScreenState extends ConsumerState<DeclareIncidentScreen> {
  final _titleController = TextEditingController();
  final _descriptionController = TextEditingController();
  String? _serviceId;
  Severity _severity = Severity.sev2;
  String? _titleError;
  String? _serviceError;
  String? _descriptionError;
  bool _optionsAutoRefreshRequested = false;

  @override
  void dispose() {
    _titleController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  Future<void> _pickService(
    List<({FilterService service, String clientName})> services,
  ) async {
    final l10n = AppLocalizations.of(context);
    final selected = await showModalBottomSheet<String>(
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
                  l10n.declareServicePickerTitle,
                  style: Theme.of(sheetContext).textTheme.headlineSmall,
                ),
                const SizedBox(height: AppSpacing.lg),
                if (services.isEmpty)
                  Text(
                    l10n.declareServiceEmpty,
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
                        for (final entry in services)
                          Semantics(
                            button: true,
                            label: entry.service.name,
                            child: InkWell(
                              onTap: () =>
                                  Navigator.of(sheetContext)
                                      .pop(entry.service.id),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                  minHeight: AppSizes.minimumTouchTarget + 8,
                                ),
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(
                                    vertical: AppSpacing.sm,
                                  ),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        entry.service.name,
                                        style: ReliabilityTypography.style(
                                          size: 16,
                                          weight: FontWeight.w500,
                                        ),
                                      ),
                                      Text(
                                        entry.clientName,
                                        style: ReliabilityTypography.style(
                                          size: 12,
                                          color: AppColors.textMuted,
                                          tabular: false,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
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
    if (selected != null && mounted) {
      setState(() {
        _serviceId = selected;
        _serviceError = null;
      });
    }
  }

  Future<void> _submit() async {
    final l10n = AppLocalizations.of(context);
    final title = _titleController.text.trim();
    final description = _descriptionController.text.trim();
    final titleError = title.isEmpty ? l10n.declareTitleRequired : null;
    final serviceError = _serviceId == null
        ? l10n.declareServiceRequired
        : null;
    final descriptionError = description.isEmpty
        ? l10n.declareDescriptionRequired
        : null;
    setState(() {
      _titleError = titleError;
      _serviceError = serviceError;
      _descriptionError = descriptionError;
    });
    if (titleError != null ||
        serviceError != null ||
        descriptionError != null ||
        _serviceId == null) {
      return;
    }
    final args = DeclareIncidentArgs(
      orgId: widget.actor.orgId,
      actor: widget.actor,
    );
    final outcome = await ref
        .read(declareIncidentProvider(args).notifier)
        .submit(
          title: title,
          serviceId: _serviceId!,
          severity: _severity,
          description: description,
        );
    if (!mounted) {
      return;
    }
    if (outcome == null) {
      final created = ref.read(declareIncidentProvider(args)).value?.created;
      if (created != null) {
        context.pushReplacement('/app/incidents/${created.id}');
      }
      return;
    }
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(incidentFailureActionMessage(l10n, outcome))),
    );
  }

  String _severityDescription(AppLocalizations l10n, Severity severity) {
    return switch (severity) {
      Severity.sev1 => l10n.severityOptionSev1Body,
      Severity.sev2 => l10n.severityOptionSev2Body,
      Severity.sev3 => l10n.severityOptionSev3Body,
      Severity.sev4 => l10n.severityOptionSev4Body,
    };
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final theme = Theme.of(context);
    if (!widget.actor.canDeclare) {
      return Scaffold(
        backgroundColor: AppColors.black,
        body: GlowBackground(
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(AppSpacing.xl),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  IncidentBackRow(
                    label: l10n.incidentsTitle,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                  const SizedBox(height: AppSpacing.xl),
                  StateView(
                    type: StateViewType.forbidden,
                    title: l10n.forbiddenTitle,
                    message: l10n.forbiddenBody,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    final optionsArgs = FilterOptionsArgs(orgId: widget.actor.orgId);
    final optionsProvider = incidentFilterOptionsProvider(optionsArgs);
    final optionsState = ref.watch(optionsProvider).value;
    if (optionsState != null &&
        (optionsState.loading ||
            (optionsState.refreshing && optionsState.fromCache)) &&
        !_optionsAutoRefreshRequested) {
      _optionsAutoRefreshRequested = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref.read(optionsProvider.notifier).refresh();
        }
      });
    }
    final options = optionsState?.options;
    final clientsById = <String, String>{
      for (final client in options?.clients ?? const <FilterClient>[])
        client.id: client.name,
    };
    final services = <({FilterService service, String clientName})>[
      for (final service in options?.services ?? const <FilterService>[])
        (
          service: service,
          clientName: clientsById[service.clientId] ?? service.clientId,
        ),
    ];
    ({FilterService service, String clientName})? selectedService;
    for (final entry in services) {
      if (entry.service.id == _serviceId) {
        selectedService = entry;
      }
    }
    String serviceLabel = l10n.declareServicePlaceholder;
    if (selectedService != null) {
      serviceLabel =
          '${selectedService.service.name}, ${selectedService.clientName}';
    }
    final declareArgs = DeclareIncidentArgs(
      orgId: widget.actor.orgId,
      actor: widget.actor,
    );
    final declareState = ref.watch(declareIncidentProvider(declareArgs)).value;
    final submitting = declareState?.submitting == true;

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
              Text(l10n.declareTitle, style: theme.textTheme.headlineLarge),
              const SizedBox(height: AppSpacing.xs),
              Text(
                l10n.declareSubtitle,
                style: ReliabilityTypography.style(
                  size: 15,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.xl),
              Text(
                l10n.declareTitleLabel,
                style: ReliabilityTypography.style(
                  size: 14,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _titleController,
                maxLength: 160,
                decoration: InputDecoration(errorText: _titleError),
                onChanged: (_) {
                  if (_titleError != null) {
                    setState(() => _titleError = null);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.md),
              Text(
                l10n.declareServiceLabel,
                style: ReliabilityTypography.style(
                  size: 14,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Semantics(
                button: true,
                label: serviceLabel,
                child: InkWell(
                  onTap: optionsState?.loading == true
                      ? null
                      : () => _pickService(services),
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  child: InputDecorator(
                    decoration: InputDecoration(
                      errorText: _serviceError,
                      suffixIcon: const Icon(Icons.expand_more_rounded),
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: AppSpacing.xl,
                        vertical: AppSpacing.lg,
                      ),
                    ),
                    child: Text(
                      serviceLabel,
                      style: ReliabilityTypography.style(
                        size: 16,
                        color: selectedService == null
                            ? AppColors.textMuted
                            : AppColors.text,
                        tabular: false,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                l10n.declareSeverityLabel,
                style: ReliabilityTypography.style(
                  size: 14,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              Row(
                children: [
                  for (
                    var index = 0;
                    index < Severity.values.length;
                    index++
                  ) ...[
                    if (index > 0) const SizedBox(width: AppSpacing.sm),
                    Expanded(
                      child: IncidentPill(
                        label: Severity.values[index].wireName,
                        selected: _severity == Severity.values[index],
                        onTap: () =>
                            setState(() => _severity = Severity.values[index]),
                      ),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: AppSpacing.xs),
              Text(
                _severityDescription(l10n, _severity),
                style: ReliabilityTypography.style(
                  size: 13,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.lg),
              Text(
                l10n.declareDescriptionLabel,
                style: ReliabilityTypography.style(
                  size: 14,
                  color: AppColors.textMuted,
                  tabular: false,
                ),
              ),
              const SizedBox(height: AppSpacing.sm),
              TextField(
                controller: _descriptionController,
                minLines: 4,
                maxLines: 8,
                maxLength: 8000,
                decoration: InputDecoration(errorText: _descriptionError),
                onChanged: (_) {
                  if (_descriptionError != null) {
                    setState(() => _descriptionError = null);
                  }
                },
              ),
              const SizedBox(height: AppSpacing.md),
              IncidentBanner(
                message: l10n.declareNoPagingNote,
                icon: Icons.notifications_off_outlined,
              ),
              const SizedBox(height: AppSpacing.lg),
              ReliabilityPrimaryButton(
                label: submitting ? l10n.declareCreating : l10n.declareSubmit,
                isLoading: submitting,
                onPressed: submitting ? null : _submit,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
