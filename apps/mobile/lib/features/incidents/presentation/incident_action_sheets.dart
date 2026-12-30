import 'package:design_system/design_system.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../../../core/domain/severity.dart';
import '../../../l10n/app_localizations.dart';
import '../application/incident_list_controller.dart';
import '../application/incidents_providers.dart';
import '../domain/incident_models.dart';
import 'incident_ui.dart';

final class NoteSheetResult {
  const NoteSheetResult(this.note);

  final String? note;
}

Future<T?> _showBottomSheet<T>({
  required BuildContext context,
  required WidgetBuilder builder,
}) {
  return showModalBottomSheet<T>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    builder: builder,
  );
}

class _SheetFrame extends StatelessWidget {
  const _SheetFrame({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: EdgeInsets.only(
          left: AppSpacing.md,
          right: AppSpacing.md,
          bottom: MediaQuery.viewInsetsOf(context).bottom + AppSpacing.md,
        ),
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
                ...children,
              ],
            ),
          ),
        ),
      ),
    );
  }
}

Future<String?> showAssignSheet({
  required BuildContext context,
  required int incidentNumber,
  required List<IncidentResponder> responders,
  required IncidentActor actor,
}) {
  return _showBottomSheet<String>(
    context: context,
    builder: (sheetContext) => _AssignSheet(
      incidentNumber: incidentNumber,
      responders: responders,
      actor: actor,
      sheetContext: sheetContext,
    ),
  );
}

class _AssignSheet extends StatefulWidget {
  const _AssignSheet({
    required this.incidentNumber,
    required this.responders,
    required this.actor,
    required this.sheetContext,
  });

  final int incidentNumber;
  final List<IncidentResponder> responders;
  final IncidentActor actor;
  final BuildContext sheetContext;

  @override
  State<_AssignSheet> createState() => _AssignSheetState();
}

class _AssignSheetState extends State<_AssignSheet> {
  String? _selectedUserId;
  late String _selectedName;

  @override
  void initState() {
    super.initState();
    _selectedName = '';
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final candidates = <({String id, String name})>[];
    for (final responder in widget.responders) {
      candidates.add((id: responder.userId, name: responder.fullName));
    }
    if (!candidates.any((item) => item.id == widget.actor.userId)) {
      candidates.add((id: widget.actor.userId, name: widget.actor.userName));
    }
    return _SheetFrame(
      children: [
        Text(
          l10n.assignTitle(widget.incidentNumber),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.assignSubtitle,
          style: ReliabilityTypography.style(
            size: 14,
            color: AppColors.textMuted,
            tabular: false,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (candidates.isEmpty)
          Text(
            l10n.assignNoCandidates,
            style: ReliabilityTypography.style(
              size: 14,
              color: AppColors.textMuted,
              tabular: false,
            ),
          )
        else
          GlassSurface(
            blur: false,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              children: [
                for (var index = 0; index < candidates.length; index++) ...[
                  if (index > 0) const Divider(height: 1),
                  _PersonRow(
                    name: candidates[index].name,
                    subtitle: candidates[index].id == widget.actor.userId
                        ? l10n.respondersYou
                        : null,
                    selected: _selectedUserId == candidates[index].id,
                    onTap: () => setState(() {
                      _selectedUserId = candidates[index].id;
                      _selectedName = candidates[index].name;
                    }),
                  ),
                ],
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        ReliabilityPrimaryButton(
          label: _selectedUserId == null
              ? l10n.actionAssign
              : (_selectedUserId == widget.actor.userId
                    ? l10n.assignToMe
                    : l10n.assignConfirm(_selectedName)),
          onPressed: _selectedUserId == null
              ? null
              : () => Navigator.of(widget.sheetContext).pop(_selectedUserId),
        ),
      ],
    );
  }
}

class _PersonRow extends StatelessWidget {
  const _PersonRow({
    required this.name,
    required this.selected,
    required this.onTap,
    this.subtitle,
  });

  final String name;
  final String? subtitle;
  final bool selected;
  final VoidCallback onTap;

  String get _initials {
    final words = name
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
    return Semantics(
      button: true,
      selected: selected,
      label: name,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: AppSizes.minimumTouchTarget + 8,
          ),
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: AppSpacing.lg,
              vertical: AppSpacing.sm,
            ),
            child: Row(
              children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.greenForest.withValues(alpha: 0.6),
                    border: Border.all(
                      color: AppColors.green.withValues(alpha: 0.5),
                    ),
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
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        name,
                        style: ReliabilityTypography.style(
                          size: 16,
                          weight: FontWeight.w500,
                        ),
                      ),
                      if (subtitle != null)
                        Text(
                          subtitle!,
                          style: ReliabilityTypography.style(
                            size: 13,
                            color: AppColors.textMuted,
                            tabular: false,
                          ),
                        ),
                    ],
                  ),
                ),
                if (selected)
                  Container(
                    width: 32,
                    height: 32,
                    decoration: const BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.primary,
                    ),
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.check_rounded,
                      size: 20,
                      color: AppColors.ink,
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

Future<Severity?> showSeveritySheet({
  required BuildContext context,
  required Severity current,
}) {
  return _showBottomSheet<Severity>(
    context: context,
    builder: (sheetContext) =>
        _SeveritySheet(current: current, sheetContext: sheetContext),
  );
}

class _SeveritySheet extends StatefulWidget {
  const _SeveritySheet({required this.current, required this.sheetContext});

  final Severity current;
  final BuildContext sheetContext;

  @override
  State<_SeveritySheet> createState() => _SeveritySheetState();
}

class _SeveritySheetState extends State<_SeveritySheet> {
  late Severity _selected;

  @override
  void initState() {
    super.initState();
    _selected = widget.current;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    String title(Severity severity) {
      return switch (severity) {
        Severity.sev1 => l10n.severityOptionSev1Title,
        Severity.sev2 => l10n.severityOptionSev2Title,
        Severity.sev3 => l10n.severityOptionSev3Title,
        Severity.sev4 => l10n.severityOptionSev4Title,
      };
    }

    String body(Severity severity) {
      return switch (severity) {
        Severity.sev1 => l10n.severityOptionSev1Body,
        Severity.sev2 => l10n.severityOptionSev2Body,
        Severity.sev3 => l10n.severityOptionSev3Body,
        Severity.sev4 => l10n.severityOptionSev4Body,
      };
    }

    return _SheetFrame(
      children: [
        Text(
          l10n.severitySheetTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.severitySheetSubtitle,
          style: ReliabilityTypography.style(
            size: 14,
            color: AppColors.textMuted,
            tabular: false,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        GlassSurface(
          blur: false,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            children: [
              for (var index = 0; index < Severity.values.length; index++) ...[
                if (index > 0) const Divider(height: 1),
                _SeverityOptionRow(
                  severity: Severity.values[index],
                  title: title(Severity.values[index]),
                  body: body(Severity.values[index]),
                  selected: _selected == Severity.values[index],
                  onTap: () =>
                      setState(() => _selected = Severity.values[index]),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        ReliabilityPrimaryButton(
          label: l10n.severityConfirm(_selected.wireName),
          onPressed: _selected == widget.current
              ? null
              : () => Navigator.of(widget.sheetContext).pop(_selected),
        ),
      ],
    );
  }
}

class _SeverityOptionRow extends StatelessWidget {
  const _SeverityOptionRow({
    required this.severity,
    required this.title,
    required this.body,
    required this.selected,
    required this.onTap,
  });

  final Severity severity;
  final String title;
  final String body;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      selected: selected,
      label: '${severity.wireName} $title',
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              SeverityBadge(level: incidentSeverityLevel(severity)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: ReliabilityTypography.style(
                        size: 16,
                        weight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      body,
                      style: ReliabilityTypography.style(
                        size: 13,
                        color: AppColors.textMuted,
                        tabular: false,
                      ),
                    ),
                  ],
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

Future<String?> showNoteSheet({required BuildContext context}) {
  return _showBottomSheet<String>(
    context: context,
    builder: (sheetContext) => _NoteSheet(sheetContext: sheetContext),
  );
}

class _NoteSheet extends StatefulWidget {
  const _NoteSheet({required this.sheetContext});

  final BuildContext sheetContext;

  @override
  State<_NoteSheet> createState() => _NoteSheetState();
}

class _NoteSheetState extends State<_NoteSheet> {
  final _controller = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _SheetFrame(
      children: [
        Text(
          l10n.noteSheetTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.noteSheetSubtitle,
          style: ReliabilityTypography.style(
            size: 14,
            color: AppColors.textMuted,
            tabular: false,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: _controller,
          minLines: 4,
          maxLines: 8,
          maxLength: 4000,
          decoration: InputDecoration(
            hintText: l10n.noteHint,
            errorText: _error,
          ),
          onChanged: (_) {
            if (_error != null) {
              setState(() => _error = null);
            }
          },
        ),
        const SizedBox(height: AppSpacing.md),
        ReliabilityPrimaryButton(
          label: l10n.noteSubmit,
          onPressed: () {
            final value = _controller.text.trim();
            if (value.isEmpty) {
              setState(() => _error = l10n.noteValidation);
              return;
            }
            Navigator.of(widget.sheetContext).pop(value);
          },
        ),
      ],
    );
  }
}

Future<NoteSheetResult?> showResolveSheet({
  required BuildContext context,
  required int incidentNumber,
}) {
  return _showBottomSheet<NoteSheetResult>(
    context: context,
    builder: (sheetContext) => _ResolveSheet(
      incidentNumber: incidentNumber,
      sheetContext: sheetContext,
    ),
  );
}

class _ResolveSheet extends StatefulWidget {
  const _ResolveSheet({
    required this.incidentNumber,
    required this.sheetContext,
  });

  final int incidentNumber;
  final BuildContext sheetContext;

  @override
  State<_ResolveSheet> createState() => _ResolveSheetState();
}

class _ResolveSheetState extends State<_ResolveSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _SheetFrame(
      children: [
        Text(
          l10n.resolveSheetTitle(widget.incidentNumber),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.resolveSheetSubtitle,
          style: ReliabilityTypography.style(
            size: 14,
            color: AppColors.textMuted,
            tabular: false,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: _controller,
          minLines: 3,
          maxLines: 6,
          maxLength: 2000,
          decoration: InputDecoration(hintText: l10n.resolveNoteLabel),
        ),
        const SizedBox(height: AppSpacing.lg),
        ReliabilityPrimaryButton(
          label: l10n.resolveConfirm,
          icon: Icons.check_rounded,
          onPressed: () => Navigator.of(widget.sheetContext).pop(
            NoteSheetResult(
              _controller.text.trim().isEmpty ? null : _controller.text.trim(),
            ),
          ),
        ),
      ],
    );
  }
}

Future<NoteSheetResult?> showReopenSheet({
  required BuildContext context,
  required int incidentNumber,
}) {
  return _showBottomSheet<NoteSheetResult>(
    context: context,
    builder: (sheetContext) => _ReopenSheet(
      incidentNumber: incidentNumber,
      sheetContext: sheetContext,
    ),
  );
}

class _ReopenSheet extends StatefulWidget {
  const _ReopenSheet({
    required this.incidentNumber,
    required this.sheetContext,
  });

  final int incidentNumber;
  final BuildContext sheetContext;

  @override
  State<_ReopenSheet> createState() => _ReopenSheetState();
}

class _ReopenSheetState extends State<_ReopenSheet> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return _SheetFrame(
      children: [
        Text(
          l10n.reopenSheetTitle(widget.incidentNumber),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.reopenSheetSubtitle,
          style: ReliabilityTypography.style(
            size: 14,
            color: AppColors.textMuted,
            tabular: false,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        TextField(
          controller: _controller,
          minLines: 2,
          maxLines: 5,
          maxLength: 2000,
          decoration: InputDecoration(hintText: l10n.reopenNoteLabel),
        ),
        const SizedBox(height: AppSpacing.lg),
        ReliabilityPrimaryButton(
          label: l10n.reopenConfirm,
          icon: Icons.refresh_rounded,
          onPressed: () => Navigator.of(widget.sheetContext).pop(
            NoteSheetResult(
              _controller.text.trim().isEmpty ? null : _controller.text.trim(),
            ),
          ),
        ),
      ],
    );
  }
}

Future<String?> showMergeSheet({
  required BuildContext context,
  required String orgId,
  required String currentIncidentId,
  required int currentIncidentNumber,
}) {
  return _showBottomSheet<String>(
    context: context,
    builder: (sheetContext) => _MergeSheet(
      orgId: orgId,
      currentIncidentId: currentIncidentId,
      currentIncidentNumber: currentIncidentNumber,
      sheetContext: sheetContext,
    ),
  );
}

class _MergeSheet extends ConsumerStatefulWidget {
  const _MergeSheet({
    required this.orgId,
    required this.currentIncidentId,
    required this.currentIncidentNumber,
    required this.sheetContext,
  });

  final String orgId;
  final String currentIncidentId;
  final int currentIncidentNumber;
  final BuildContext sheetContext;

  @override
  ConsumerState<_MergeSheet> createState() => _MergeSheetState();
}

class _MergeSheetState extends ConsumerState<_MergeSheet> {
  String? _selectedId;
  int? _selectedNumber;
  bool _requested = false;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final args = IncidentListArgs(
      orgId: widget.orgId,
      filter: const IncidentListFilter(
        statuses: [
          IncidentStatus.triggered,
          IncidentStatus.investigating,
          IncidentStatus.monitoring,
        ],
      ),
    );
    final provider = incidentListProvider(args);
    final state = ref.watch(provider).value;
    if (state != null &&
        (state.loading || (state.refreshing && state.fromCache)) &&
        !_requested) {
      _requested = true;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          ref.read(provider.notifier).refresh();
        }
      });
    }
    final candidates = (state?.page?.items ?? const <IncidentSummary>[])
        .where((item) => item.id != widget.currentIncidentId)
        .toList(growable: false);

    return _SheetFrame(
      children: [
        Text(
          l10n.mergeSheetTitle(widget.currentIncidentNumber),
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.mergeSheetSubtitle,
          style: ReliabilityTypography.style(
            size: 14,
            color: AppColors.textMuted,
            height: 1.4,
            tabular: false,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        if (state == null || (state.loading && candidates.isEmpty))
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.lg),
            child: Text(
              l10n.mergeLoading,
              style: ReliabilityTypography.style(
                size: 14,
                color: AppColors.textMuted,
                tabular: false,
              ),
            ),
          )
        else if (candidates.isEmpty)
          Text(
            l10n.mergeEmpty,
            style: ReliabilityTypography.style(
              size: 14,
              color: AppColors.textMuted,
              tabular: false,
            ),
          )
        else
          GlassSurface(
            blur: false,
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
            child: Column(
              children: [
                for (var index = 0; index < candidates.length; index++) ...[
                  if (index > 0) const Divider(height: 1),
                  _MergeCandidateRow(
                    incident: candidates[index],
                    selected: _selectedId == candidates[index].id,
                    onTap: () => setState(() {
                      _selectedId = candidates[index].id;
                      _selectedNumber = candidates[index].number;
                    }),
                  ),
                ],
              ],
            ),
          ),
        const SizedBox(height: AppSpacing.lg),
        ReliabilityPrimaryButton(
          label: _selectedNumber == null
              ? l10n.actionMerge
              : l10n.mergeConfirm(
                  _selectedNumber!,
                  widget.currentIncidentNumber,
                ),
          onPressed: _selectedId == null
              ? null
              : () => Navigator.of(widget.sheetContext).pop(_selectedId),
        ),
      ],
    );
  }
}

class _MergeCandidateRow extends StatelessWidget {
  const _MergeCandidateRow({
    required this.incident,
    required this.selected,
    required this.onTap,
  });

  final IncidentSummary incident;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Semantics(
      button: true,
      selected: selected,
      label: incident.title,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppSpacing.lg,
            vertical: AppSpacing.sm,
          ),
          child: Row(
            children: [
              SeverityBadge(level: incidentSeverityLevel(incident.severity)),
              const SizedBox(width: AppSpacing.md),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      incident.title,
                      style: ReliabilityTypography.style(
                        size: 15,
                        weight: FontWeight.w500,
                      ),
                    ),
                    Text(
                      '${l10n.incidentNumber(incident.number)}, ${formatClockTime(incident.createdAt)}, ${incident.serviceName}',
                      style: ReliabilityTypography.style(
                        size: 13,
                        color: AppColors.textMuted,
                        tabular: false,
                      ),
                    ),
                  ],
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

Future<({String userId, ResponderRole role})?> showResponderSheet({
  required BuildContext context,
  required List<IncidentResponder> responders,
  required IncidentActor actor,
}) {
  return _showBottomSheet<({String userId, ResponderRole role})>(
    context: context,
    builder: (sheetContext) => _ResponderSheet(
      responders: responders,
      actor: actor,
      sheetContext: sheetContext,
    ),
  );
}

class _ResponderSheet extends StatefulWidget {
  const _ResponderSheet({
    required this.responders,
    required this.actor,
    required this.sheetContext,
  });

  final List<IncidentResponder> responders;
  final IncidentActor actor;
  final BuildContext sheetContext;

  @override
  State<_ResponderSheet> createState() => _ResponderSheetState();
}

class _ResponderSheetState extends State<_ResponderSheet> {
  String? _userId;
  ResponderRole _role = ResponderRole.responder;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    final candidates = <({String id, String name})>[];
    for (final responder in widget.responders) {
      candidates.add((id: responder.userId, name: responder.fullName));
    }
    if (!candidates.any((item) => item.id == widget.actor.userId)) {
      candidates.add((id: widget.actor.userId, name: widget.actor.userName));
    }
    return _SheetFrame(
      children: [
        Text(
          l10n.respondersRoleTitle,
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        const SizedBox(height: AppSpacing.xs),
        Text(
          l10n.respondersRoleSubtitle,
          style: ReliabilityTypography.style(
            size: 14,
            color: AppColors.textMuted,
            tabular: false,
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        GlassSurface(
          blur: false,
          padding: const EdgeInsets.symmetric(vertical: AppSpacing.sm),
          child: Column(
            children: [
              for (var index = 0; index < candidates.length; index++) ...[
                if (index > 0) const Divider(height: 1),
                _PersonRow(
                  name: candidates[index].name,
                  subtitle: candidates[index].id == widget.actor.userId
                      ? l10n.respondersYou
                      : null,
                  selected: _userId == candidates[index].id,
                  onTap: () => setState(() {
                    _userId = candidates[index].id;
                    for (final responder in widget.responders) {
                      if (responder.userId == candidates[index].id) {
                        _role = responder.role;
                      }
                    }
                  }),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: AppSpacing.lg),
        Text(
          l10n.respondersChooseRole,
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
            for (final role in ResponderRole.values)
              IncidentPill(
                label: responderRoleLabel(l10n, role),
                selected: _role == role,
                onTap: () => setState(() => _role = role),
              ),
          ],
        ),
        const SizedBox(height: AppSpacing.lg),
        ReliabilityPrimaryButton(
          label: l10n.respondersSave,
          onPressed: _userId == null
              ? null
              : () =>
                    Navigator.of(widget.sheetContext)
                        .pop((userId: _userId!, role: _role)),
        ),
      ],
    );
  }
}
