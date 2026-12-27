import 'package:material_ui/material_ui.dart';

import '../models/coloring_example.dart';
import '../models/saved_item.dart';
import '../services/collection_controller.dart';
import '../widgets/gradient_button.dart';
import '../widgets/illustrative_art_painter.dart';
import '../widgets/save_note_dialog.dart';

class ExampleStudioScreen extends StatefulWidget {
  const ExampleStudioScreen({
    super.key,
    required this.example,
    required this.controller,
  });

  final ColoringExample example;
  final CollectionController controller;

  @override
  State<ExampleStudioScreen> createState() => _ExampleStudioScreenState();
}

class _ExampleStudioScreenState extends State<ExampleStudioScreen> {
  late int _activeStageIndex;

  @override
  void initState() {
    super.initState();
    _activeStageIndex = widget.example.stages.length - 1;
  }

  @override
  Widget build(BuildContext context) {
    final example = widget.example;
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final stageColors = example.stages
        .take(_activeStageIndex + 1)
        .map((s) => s.color)
        .toList();

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final isSaved = widget.controller.isSaved(
          SavedItemType.example,
          example.id,
        );
        final savedItem = widget.controller.getSavedItem(
          SavedItemType.example,
          example.id,
        );

        return Scaffold(
          appBar: AppBar(
            title: Text(example.title),
            actions: [
              IconButton(
                tooltip: isSaved ? 'Remove from collection' : 'Save study',
                icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () => widget.controller.toggleSaved(
                  SavedItemType.example,
                  example.id,
                ),
              ),
            ],
          ),
          body: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 100),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IllustrativeArtView(
                  motif: example.motif,
                  palette: stageColors,
                  imageAsset: example.imageAsset,
                  height: 224,
                  borderRadius: BorderRadius.circular(22),
                ),
                const SizedBox(height: 16),
                Text(
                  '${example.tradition} • ${example.period}',
                  style: textTheme.labelLarge?.copyWith(
                    color: scheme.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  example.summary,
                  style: textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 14),
                Card(
                  color: scheme.tertiary.withValues(alpha: 0.1),
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.lightbulb_outline,
                          color: scheme.tertiary,
                          size: 20,
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Text(
                            example.techniqueHighlight,
                            style: textTheme.bodySmall?.copyWith(height: 1.45),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Interactive Layer Breakdown',
                  style: textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  'Slide or tap a stage below to preview how historical color builds up.',
                  style: textTheme.bodySmall?.copyWith(
                    color: scheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: SizedBox(
                    height: 136,
                    width: double.infinity,
                    child: CustomPaint(
                      painter: IllustrativeArtPainter(
                        motif: example.motif,
                        palette: stageColors,
                      ),
                    ),
                  ),
                ),
                if (example.stages.length > 1) ...[
                  const SizedBox(height: 8),
                  Slider(
                    value: _activeStageIndex.toDouble(),
                    min: 0,
                    max: (example.stages.length - 1).toDouble(),
                    divisions: example.stages.length - 1,
                    label: example.stages[_activeStageIndex].label,
                    onChanged: (v) =>
                        setState(() => _activeStageIndex = v.round()),
                  ),
                ],
                const SizedBox(height: 6),
                for (int i = 0; i < example.stages.length; i++) ...[
                  Card(
                    color: i == _activeStageIndex
                        ? scheme.primary.withValues(alpha: 0.1)
                        : null,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => setState(() => _activeStageIndex = i),
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Row(
                          children: [
                            Container(
                              width: 34,
                              height: 34,
                              decoration: BoxDecoration(
                                color: example.stages[i].color,
                                borderRadius: BorderRadius.circular(10),
                                border: Border.all(
                                  color: scheme.outlineVariant,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    example.stages[i].label,
                                    style: textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    example.stages[i].note,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Icon(
                              i <= _activeStageIndex
                                  ? Icons.visibility
                                  : Icons.visibility_off_outlined,
                              size: 18,
                              color: i <= _activeStageIndex
                                  ? scheme.primary
                                  : scheme.onSurfaceVariant,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                if (savedItem != null && savedItem.note.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Card(
                    color: scheme.primary.withValues(alpha: 0.08),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Text(
                        'Your note: ${savedItem.note}',
                        style: textTheme.bodySmall,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          bottomNavigationBar: SafeArea(
            top: false,
            child: Container(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              decoration: BoxDecoration(
                color: scheme.surface,
                border: Border(top: BorderSide(color: scheme.outlineVariant)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: GradientButton.icon(
                        onPressed: () => widget.controller.toggleSaved(
                          SavedItemType.example,
                          example.id,
                        ),
                        icon: isSaved ? Icons.bookmark : Icons.bookmark_border,
                        label: isSaved ? 'Saved in Collection' : 'Save Study',
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  OutlinedButton.icon(
                    onPressed: () async {
                      final note = await showSaveNoteDialog(
                        context,
                        title: example.title,
                        initialNote: savedItem?.note ?? '',
                      );
                      if (note != null) {
                        await widget.controller.updateNote(
                          SavedItemType.example,
                          example.id,
                          note,
                        );
                      }
                    },
                    icon: const Icon(Icons.edit_note),
                    label: const Text('Note'),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
