import 'package:material_ui/material_ui.dart';

import '../models/custom_gradient.dart';
import '../services/collection_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/color_picker_dialog.dart';
import '../widgets/gradient_button.dart';
import '../widgets/gradient_export_sheet.dart';
import '../widgets/theme_mode_button.dart';

class GradientStudioScreen extends StatefulWidget {
  const GradientStudioScreen({
    super.key,
    required this.controller,
    this.initialGradient,
  });

  final CollectionController controller;
  final CustomGradient? initialGradient;

  @override
  State<GradientStudioScreen> createState() => _GradientStudioScreenState();
}

class _GradientStudioScreenState extends State<GradientStudioScreen> {
  static const List<CustomGradient> _presets = [
    CustomGradient(
      id: 'preset_royal',
      name: 'Royal Contrast',
      colors: [Color(0xFF2E4FA3), Color(0xFFE6A93A), Color(0xFFB94A4A)],
      angle: 135,
    ),
    CustomGradient(
      id: 'preset_garden',
      name: 'Sunlit Garden',
      colors: [Color(0xFF8A9A7B), Color(0xFFF2DDA4), Color(0xFFD97C5A)],
      angle: 120,
    ),
    CustomGradient(
      id: 'preset_coast',
      name: 'Coastal Calm',
      colors: [Color(0xFF2F4858), Color(0xFF9BC7C5), Color(0xFFE8DCC8)],
      angle: 160,
    ),
    CustomGradient(
      id: 'preset_ochre',
      name: 'Earth & Ochre',
      colors: [Color(0xFF5A4632), Color(0xFFA65A3A), Color(0xFFD2A24C)],
      angle: 90,
    ),
    CustomGradient(
      id: 'preset_pastel',
      name: 'Modern Pastel',
      colors: [Color(0xFFC9B7E8), Color(0xFFBFE3D5), Color(0xFFF4C7B3)],
      angle: 45,
    ),
    CustomGradient(
      id: 'preset_imperial',
      name: 'Imperial Plum',
      colors: [Color(0xFF6B2D5C), Color(0xFFD89B34), Color(0xFFF6F4EE)],
      angle: 140,
    ),
    CustomGradient(
      id: 'preset_cobalt_sun',
      name: 'Cobalt Sun',
      colors: [Color(0xFF173F6B), Color(0xFF2E5894), Color(0xFFF0B429)],
      angle: 125,
    ),
    CustomGradient(
      id: 'preset_patina',
      name: 'Verdigris Patina',
      colors: [Color(0xFF4A9B8E), Color(0xFF267A5E), Color(0xFF5A3E2B)],
      angle: 110,
    ),
    CustomGradient(
      id: 'preset_saffron_dusk',
      name: 'Saffron Dusk',
      colors: [Color(0xFFE5A41A), Color(0xFF9E2A3B), Color(0xFF2B2926)],
      angle: 150,
    ),
    CustomGradient(
      id: 'preset_chalk_sky',
      name: 'Chalk & Sky',
      colors: [Color(0xFFF6F4EE), Color(0xFF2C5F8A), Color(0xFFEBE4D8)],
      angle: 75,
    ),
    CustomGradient(
      id: 'preset_madder_moss',
      name: 'Madder & Moss',
      colors: [Color(0xFF9E2A3B), Color(0xFF267A5E), Color(0xFFB9884B)],
      angle: 135,
    ),
    CustomGradient(
      id: 'preset_colora',
      name: 'Colora Signature',
      colors: [AppTheme.purple, AppTheme.teal],
      angle: 90,
    ),
  ];

  late List<Color> _colors;
  late double _angle;
  late GradientKind _kind;
  late String _savedId;
  late final TextEditingController _name;

  @override
  void initState() {
    super.initState();
    final initial = widget.initialGradient;
    _colors = List<Color>.from(initial?.colors ?? _presets.last.colors);
    _angle = initial?.angle ?? 135;
    _kind = initial?.kind ?? GradientKind.linear;
    _savedId = initial?.id ?? '';
    _name = TextEditingController(text: initial?.name ?? 'My Custom Gradient');
  }

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  CustomGradient _currentGradient() => CustomGradient(
        id: _savedId,
        name: _name.text.trim().isEmpty ? 'Custom Gradient' : _name.text.trim(),
        colors: List<Color>.from(_colors),
        angle: _angle,
        kind: _kind,
      );

  Future<void> _editColor(int index) async {
    final picked = await showColorPickerDialog(
      context,
      initialColor: _colors[index],
    );
    if (picked == null || !mounted) return;
    setState(() => _colors[index] = picked);
  }

  Future<void> _addColor() async {
    if (_colors.length >= 5) return;
    final picked = await showColorPickerDialog(
      context,
      initialColor: _colors.last,
    );
    if (picked == null || !mounted) return;
    setState(() => _colors.add(picked));
  }

  Future<void> _save() async {
    final messenger = ScaffoldMessenger.of(context);
    final saved = await widget.controller.saveGradient(_currentGradient());
    if (!mounted) return;
    setState(() => _savedId = saved.id);
    messenger.showSnackBar(
      SnackBar(content: Text('Saved "${saved.name}" to your gradients')),
    );
  }

  void _loadGradient(CustomGradient gradient) {
    setState(() {
      _savedId = gradient.id;
      _colors = List<Color>.from(gradient.colors);
      _angle = gradient.angle;
      _kind = gradient.kind;
      _name.text = gradient.name;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final preview = _currentGradient();

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final savedGradients = widget.controller.customGradients;
        return Scaffold(
          body: CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              title: const Text('Gradient Studio'),
              actions: [ThemeModeButton(controller: widget.controller)],
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
              sliver: SliverList.list(
                children: [
                  Container(
                    height: 220,
                    decoration: BoxDecoration(
                      gradient: preview.toFlutterGradient(),
                      borderRadius: BorderRadius.circular(24),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                    child: Align(
                      alignment: Alignment.bottomLeft,
                      child: Padding(
                        padding: const EdgeInsets.all(18),
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 12,
                            vertical: 8,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.32),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                preview.name,
                                style: textTheme.titleMedium?.copyWith(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '${preview.kind == GradientKind.radial ? 'Radial' : '${preview.angle.round()}° Linear'} • ${preview.cssStops}',
                                style: textTheme.labelSmall?.copyWith(
                                  color: Colors.white.withValues(alpha: 0.85),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Expanded(
                        child: GradientButton.icon(
                          onPressed: _save,
                          icon: Icons.bookmark_add_outlined,
                          label: _savedId.isEmpty ? 'Save Gradient' : 'Update Saved',
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: FilledButton.tonalIcon(
                          onPressed: () => showGradientExportSheet(
                            context,
                            gradient: preview,
                          ),
                          icon: const Icon(Icons.ios_share_outlined),
                          label: const Text('Export'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Color Stops',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            'Tap a stop to edit it. Use 2 to 5 colors.',
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Wrap(
                            spacing: 10,
                            runSpacing: 10,
                            crossAxisAlignment: WrapCrossAlignment.center,
                            children: [
                              for (var i = 0; i < _colors.length; i++) ...[
                                _ColorStopChip(
                                  color: _colors[i],
                                  onTap: () => _editColor(i),
                                  onRemove: _colors.length > 2
                                      ? () => setState(() => _colors.removeAt(i))
                                      : null,
                                ),
                              ],
                              if (_colors.length < 5)
                                ActionChip(
                                  avatar: const Icon(Icons.add, size: 18),
                                  label: const Text('Add'),
                                  onPressed: _addColor,
                                ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Direction & Style',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          SegmentedButton<GradientKind>(
                            segments: const [
                              ButtonSegment(
                                value: GradientKind.linear,
                                label: Text('Linear'),
                                icon: Icon(Icons.linear_scale),
                              ),
                              ButtonSegment(
                                value: GradientKind.radial,
                                label: Text('Radial'),
                                icon: Icon(Icons.radio_button_checked_outlined),
                              ),
                            ],
                            selected: {_kind},
                            onSelectionChanged: (selection) =>
                                setState(() => _kind = selection.first),
                          ),
                          if (_kind == GradientKind.linear) ...[
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                Text(
                                  'Angle',
                                  style: textTheme.labelLarge?.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                const Spacer(),
                                Text(
                                  '${_angle.round()}°',
                                  style: textTheme.labelLarge?.copyWith(
                                    color: scheme.primary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                            Slider(
                              value: _angle,
                              min: 0,
                              max: 360,
                              onChanged: (v) => setState(() => _angle = v),
                            ),
                            Wrap(
                              spacing: 8,
                              children: [
                                for (final preset in [0.0, 45.0, 90.0, 135.0, 180.0])
                                  ChoiceChip(
                                    label: Text('${preset.round()}°'),
                                    selected: (_angle - preset).abs() < 1,
                                    onSelected: (_) =>
                                        setState(() => _angle = preset),
                                  ),
                              ],
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Gradient Name',
                            style: textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 10),
                          TextField(
                            controller: _name,
                            onChanged: (_) => setState(() {}),
                            textCapitalization: TextCapitalization.words,
                            decoration: const InputDecoration(
                              hintText: 'Name your gradient',
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Quick Presets',
                    style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 96,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemCount: _presets.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final preset = _presets[index];
                        return SizedBox(
                          width: 150,
                          child: InkWell(
                            onTap: () => _loadGradient(preset.copyWith(id: _savedId)),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: scheme.outlineVariant),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Container(
                                      decoration: BoxDecoration(
                                        gradient: preset.toFlutterGradient(),
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    preset.name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.labelSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                  const SizedBox(height: 20),
                  Row(
                    children: [
                      Text(
                        'Saved Gradients',
                        style: textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      const Spacer(),
                      Text(
                        '${savedGradients.length} saved',
                        style: textTheme.labelMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (savedGradients.isEmpty)
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Text(
                          'Create a gradient and tap Save Gradient to keep it here for later.',
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.4,
                          ),
                        ),
                      ),
                    )
                  else
                    for (final saved in savedGradients) ...[
                      _SavedGradientTile(
                        gradient: saved,
                        isActive: saved.id == _savedId,
                        onTap: () => _loadGradient(saved),
                        onExport: () => showGradientExportSheet(
                          context,
                          gradient: saved,
                        ),
                        onDelete: () => widget.controller.deleteGradient(saved.id),
                      ),
                      const SizedBox(height: 10),
                    ],
                 ],
               ),
             ),
           ],
         ),
        );
       },
     );
   }
}

class _ColorStopChip extends StatelessWidget {
  const _ColorStopChip({
    required this.color,
    required this.onTap,
    required this.onRemove,
  });

  final Color color;
  final VoidCallback onTap;
  final VoidCallback? onRemove;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final hex = CustomGradient.hexOf(color);
    return InputChip(
      avatar: Container(
        width: 22,
        height: 22,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(color: scheme.outlineVariant),
        ),
      ),
      label: Text(hex),
      onPressed: onTap,
      onDeleted: onRemove,
      deleteIcon: onRemove == null ? const SizedBox.shrink() : null,
    );
  }
}

class _SavedGradientTile extends StatelessWidget {
  const _SavedGradientTile({
    required this.gradient,
    required this.isActive,
    required this.onTap,
    required this.onExport,
    required this.onDelete,
  });

  final CustomGradient gradient;
  final bool isActive;
  final VoidCallback onTap;
  final VoidCallback onExport;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: ListTile(
        onTap: onTap,
        leading: Container(
          width: 48,
          height: 48,
          decoration: BoxDecoration(
            gradient: gradient.toFlutterGradient(),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: scheme.outlineVariant),
          ),
        ),
        title: Text(
          gradient.name,
          style: textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
        ),
        subtitle: Text(
          gradient.cssStops,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: textTheme.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            if (isActive)
              Icon(Icons.check_circle, size: 18, color: scheme.primary),
            IconButton(
              tooltip: 'Export gradient',
              icon: const Icon(Icons.ios_share_outlined, size: 20),
              onPressed: onExport,
            ),
            IconButton(
              tooltip: 'Delete gradient',
              icon: const Icon(Icons.delete_outline, size: 20),
              onPressed: onDelete,
            ),
          ],
        ),
      ),
    );
  }
}
