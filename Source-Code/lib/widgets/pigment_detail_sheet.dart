import 'package:material_ui/material_ui.dart';

import '../data/pigments_data.dart';
import '../models/pigment.dart';
import '../models/saved_item.dart';
import '../services/collection_controller.dart';
import 'gradient_button.dart';
import 'save_note_dialog.dart';

Future<void> showPigmentDetailSheet(
  BuildContext context, {
  required Pigment pigment,
  required CollectionController controller,
}) {
  return showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (ctx) {
      return ListenableBuilder(
        listenable: controller,
        builder: (context, _) {
          final isSaved = controller.isSaved(SavedItemType.pigment, pigment.id);
          final savedItem = controller.getSavedItem(
            SavedItemType.pigment,
            pigment.id,
          );
          final scheme = Theme.of(context).colorScheme;
          final textTheme = Theme.of(context).textTheme;

          final r = (pigment.color.r * 255).round();
          final g = (pigment.color.g * 255).round();
          final b = (pigment.color.b * 255).round();

          return SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 68,
                      height: 68,
                      decoration: BoxDecoration(
                        color: pigment.color,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: scheme.outlineVariant,
                          width: 1,
                        ),
                      ),
                    ),
                    const SizedBox(width: 16),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            pigment.name,
                            style: textTheme.headlineSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          Text(
                            pigment.historicalName,
                            style: textTheme.bodyMedium?.copyWith(
                              color: scheme.onSurfaceVariant,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${pigment.hexCode}  •  RGB($r, $g, $b)',
                            style: textTheme.labelMedium?.copyWith(
                              color: scheme.primary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _MetaBadge(label: pigment.family),
                    _MetaBadge(label: pigment.origin),
                    _MetaBadge(label: pigment.era),
                    _MetaBadge(label: pigment.lightfastness),
                    _MetaBadge(label: pigment.opacity),
                  ],
                ),
                const SizedBox(height: 16),
                Text(
                  pigment.description,
                  style: textTheme.bodyMedium?.copyWith(height: 1.5),
                ),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Conservation & Handling',
                        style: textTheme.labelLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        pigment.handlingNote,
                        style: textTheme.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                          height: 1.45,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  'Historic Pairings',
                  style: textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final pairId in pigment.pairingIds)
                      if (findPigmentById(pairId) case final pair?)
                        ActionChip(
                          avatar: CircleAvatar(backgroundColor: pair.color),
                          label: Text(pair.name),
                          onPressed: () {
                            Navigator.pop(ctx);
                            showPigmentDetailSheet(
                              context,
                              pigment: pair,
                              controller: controller,
                            );
                          },
                        ),
                  ],
                ),
                if (savedItem != null && savedItem.note.isNotEmpty) ...[
                  const SizedBox(height: 14),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: scheme.primary.withValues(alpha: 0.08),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Note: ${savedItem.note}',
                      style: textTheme.bodySmall,
                    ),
                  ),
                ],
                const SizedBox(height: 20),
                Row(
                  children: [
                    Expanded(
                      child: SizedBox(
                        width: double.infinity,
                        child: GradientButton.icon(
                          onPressed: () => controller.toggleSaved(
                            SavedItemType.pigment,
                            pigment.id,
                          ),
                          icon: isSaved ? Icons.bookmark : Icons.bookmark_border,
                          label: isSaved ? 'Saved in Collection' : 'Save Pigment',
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final note = await showSaveNoteDialog(
                          context,
                          title: pigment.name,
                          initialNote: savedItem?.note ?? '',
                        );
                        if (note != null) {
                          await controller.updateNote(
                            SavedItemType.pigment,
                            pigment.id,
                            note,
                          );
                        }
                      },
                      icon: const Icon(Icons.edit_note),
                      label: const Text('Note'),
                    ),
                  ],
                ),
              ],
            ),
          );
        },
      );
    },
  );
}

class _MetaBadge extends StatelessWidget {
  const _MetaBadge({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: scheme.surfaceContainerHighest.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: scheme.outlineVariant),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
    );
  }
}
