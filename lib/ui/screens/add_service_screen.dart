import 'package:material_ui/material_ui.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';
import 'package:uuid/uuid.dart';

import '../../models/preset_model.dart';
import '../../models/service_account.dart';
import '../../models/window_type.dart';
import '../../providers/app_providers.dart';
import '../../widgets/service_brand_icon.dart';
import '../theme/app_theme.dart';

class AddServiceScreen extends ConsumerStatefulWidget {
  const AddServiceScreen({super.key});

  static Future<ServiceAccount?> show(BuildContext context) {
    return Navigator.of(context).push<ServiceAccount>(
      MaterialPageRoute(builder: (_) => const AddServiceScreen()),
    );
  }

  @override
  ConsumerState<AddServiceScreen> createState() => _AddServiceScreenState();
}

class _AddServiceScreenState extends ConsumerState<AddServiceScreen>
    with SingleTickerProviderStateMixin {
  late final TabController _tabController;
  final _presetSearchController = TextEditingController();
  final _accountLabelController = TextEditingController();

  // Custom form controllers
  final _customNameController = TextEditingController();
  final _customPlanController = TextEditingController();
  final _customLabelController = TextEditingController();
  final _customUrlController = TextEditingController();
  final _customNotesController = TextEditingController();
  final _customHoursController = TextEditingController(text: '5');
  final _customMinutesController = TextEditingController(text: '0');

  WindowType _customWindowType = WindowType.fromExhaustion;
  String _customColor = '#0087A8';
  String _searchQuery = '';

  static const _palette = [
    '#0087A8',
    '#D97757',
    '#10A37F',
    '#4285F4',
    '#6366F1',
    '#E11D48',
    '#F59E0B',
    '#52525B',
  ];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    _presetSearchController.dispose();
    _accountLabelController.dispose();
    _customNameController.dispose();
    _customPlanController.dispose();
    _customLabelController.dispose();
    _customUrlController.dispose();
    _customNotesController.dispose();
    _customHoursController.dispose();
    _customMinutesController.dispose();
    super.dispose();
  }

  Future<void> _selectPreset(ServicePreset preset) async {
    final labelController =
        TextEditingController(text: _accountLabelController.text);
    final label = await showDialog<String>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text('Add ${preset.displayName}'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (preset.resetBehaviourNotes.isNotEmpty) ...[
              Text(
                preset.resetBehaviourNotes,
                style: Theme.of(ctx).textTheme.bodySmall,
              ),
              const SizedBox(height: 14),
            ],
            TextField(
              controller: labelController,
              decoration: const InputDecoration(
                labelText: 'Account label (optional)',
                hintText: 'e.g. Personal, Work',
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(ctx).pop(labelController.text),
            child: const Text('Add service'),
          ),
        ],
      ),
    );
    labelController.dispose();

    if (label == null || !mounted) return;
    final created = await ref
        .read(appActionsProvider)
        .addServiceFromPreset(preset, accountLabel: label);
    if (mounted) Navigator.of(context).pop(created);
  }

  Future<void> _saveCustomService() async {
    final name = _customNameController.text.trim();
    if (name.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter a service name.')),
      );
      return;
    }

    final hours = int.tryParse(_customHoursController.text.trim()) ?? 0;
    final mins = int.tryParse(_customMinutesController.text.trim()) ?? 0;
    final totalMinutes = (hours * 60 + mins).clamp(1, 525600);

    final settings = await ref.read(settingsRepositoryProvider).getSettings();
    final existing = await ref.read(serviceRepositoryProvider).getAll();
    final account = ServiceAccount(
      id: const Uuid().v4(),
      serviceName: name,
      planName: _customPlanController.text.trim(),
      accountLabel: _customLabelController.text.trim(),
      windowType: _customWindowType,
      windowDurationMinutes: totalMinutes,
      resetNotes: _customNotesController.text.trim(),
      serviceUrl: _customUrlController.text.trim(),
      colorHex: _customColor,
      iconKey: 'cpu',
      preNotify5Min: settings.defaultPreNotify5Min,
      queuedPrompt: '',
      sortOrder: existing.length,
      createdAtUtc: DateTime.now().toUtc(),
    );

    await ref.read(appActionsProvider).saveService(account);
    if (mounted) Navigator.of(context).pop(account);
  }

  @override
  Widget build(BuildContext context) {
    final c = context.backAtColors;
    final presetsAsync = ref.watch(presetsProvider);

    return Scaffold(
      backgroundColor: c.canvas,
      appBar: AppBar(
        title: const Text('Add AI service'),
        bottom: TabBar(
          controller: _tabController,
          indicatorColor: c.accent,
          labelColor: c.textPrimary,
          unselectedLabelColor: c.textMuted,
          tabs: const [
            Tab(text: 'Preset library'),
            Tab(text: 'Custom service'),
          ],
        ),
      ),
      body: TabBarView(
        controller: _tabController,
        children: [
          // Preset picker
          Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: TextField(
                  controller: _presetSearchController,
                  onChanged: (v) => setState(() => _searchQuery = v.trim()),
                  decoration: const InputDecoration(
                    prefixIcon: Icon(LucideIcons.search, size: 17),
                    hintText: 'Search presets (Claude, ChatGPT, Cursor...)',
                  ),
                ),
              ),
              Expanded(
                child: presetsAsync.when(
                  loading: () =>
                      const Center(child: CircularProgressIndicator()),
                  error: (e, _) => Center(child: Text('Error: $e')),
                  data: (presets) {
                    final q = _searchQuery.toLowerCase();
                    final filtered = presets.where((p) {
                      if (q.isEmpty) return true;
                      return p.displayName.toLowerCase().contains(q) ||
                          p.windowType.label.toLowerCase().contains(q);
                    }).toList();

                    if (filtered.isEmpty) {
                      return Center(
                        child: Text(
                          'No matching presets. Try the Custom service tab.',
                          style: TextStyle(color: c.textMuted),
                        ),
                      );
                    }

                    return ListView.separated(
                      padding: const EdgeInsets.all(16),
                      itemCount: filtered.length,
                      separatorBuilder: (_, _) => const SizedBox(height: 10),
                      itemBuilder: (_, i) {
                        final p = filtered[i];
                        return Material(
                          color: c.surface,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: InkWell(
                            borderRadius: BorderRadius.circular(18),
                            onTap: () => _selectPreset(p),
                            child: Padding(
                              padding: const EdgeInsets.all(14),
                              child: Row(
                                children: [
                                  ServiceBrandIcon(
                                    serviceName: p.serviceName,
                                    presetId: p.id,
                                    iconKey: p.iconKey,
                                    colorHex: p.colorHex,
                                    size: 38,
                                  ),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          p.displayName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: TextStyle(
                                            color: c.textPrimary,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          p.windowType.shortLabel,
                                          style: TextStyle(
                                            color: c.textMuted,
                                            fontSize: 12,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 9,
                                      vertical: 4,
                                    ),
                                    decoration: BoxDecoration(
                                      color: c.surfaceSubtle,
                                      borderRadius: BorderRadius.circular(999),
                                    ),
                                    child: Text(
                                      WindowType.formatWindowDuration(
                                        p.windowDurationMinutes,
                                      ),
                                      style: TextStyle(
                                        color: c.accent,
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Icon(
                                    LucideIcons.plus,
                                    size: 18,
                                    color: c.textSecondary,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ],
          ),

          // Custom service form
          Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  TextField(
                    controller: _customNameController,
                    decoration: const InputDecoration(
                      labelText: 'Service name *',
                      hintText: 'e.g. Claude, Midjourney, v0',
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _customPlanController,
                          decoration: const InputDecoration(
                            labelText: 'Plan (optional)',
                            hintText: 'e.g. Pro, Team',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _customLabelController,
                          decoration: const InputDecoration(
                            labelText: 'Account label (optional)',
                            hintText: 'e.g. Work, Personal',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<WindowType>(
                    initialValue: _customWindowType,
                    decoration: const InputDecoration(labelText: 'Window rule'),
                    items: WindowType.values
                        .map(
                          (w) => DropdownMenuItem(
                            value: w,
                            child: Text(w.label),
                          ),
                        )
                        .toList(),
                    onChanged: (v) {
                      if (v != null) setState(() => _customWindowType = v);
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: TextField(
                          controller: _customHoursController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Cooldown hours',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: TextField(
                          controller: _customMinutesController,
                          keyboardType: TextInputType.number,
                          decoration: const InputDecoration(
                            labelText: 'Minutes',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _customUrlController,
                    decoration: const InputDecoration(
                      labelText: 'Service URL (optional)',
                      hintText: 'https://...',
                    ),
                  ),
                  const SizedBox(height: 12),
                  TextField(
                    controller: _customNotesController,
                    maxLines: 2,
                    decoration: const InputDecoration(
                      labelText: 'Reset notes (optional)',
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Color',
                    style: TextStyle(
                      color: c.textSecondary,
                      fontSize: 13,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 10,
                    children: _palette.map((hex) {
                      final color = parseHexColor(hex);
                      final selected = _customColor == hex;
                      return GestureDetector(
                        onTap: () => setState(() => _customColor = hex),
                        child: Container(
                          width: 28,
                          height: 28,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                            border: selected
                                ? Border.all(color: c.textPrimary, width: 2.5)
                                : null,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: _saveCustomService,
                      child: const Text('Save custom service'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
