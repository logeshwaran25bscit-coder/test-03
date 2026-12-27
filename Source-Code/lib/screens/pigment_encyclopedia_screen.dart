import 'package:material_ui/material_ui.dart';

import '../models/pigment.dart';
import '../models/saved_item.dart';
import '../services/collection_controller.dart';
import '../widgets/gradient_button.dart';
import '../widgets/save_note_dialog.dart';
import '../widgets/swatch_strip.dart';
import '../data/pigments_data.dart';

class PigmentEncyclopediaScreen extends StatelessWidget {
  const PigmentEncyclopediaScreen({
    super.key,
    required this.pigment,
    required this.controller,
    this.scannedColor,
  });

  final Pigment pigment;
  final CollectionController controller;
  final Color? scannedColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final isSaved = controller.isSaved(SavedItemType.pigment, pigment.id);
        final savedItem =
            controller.getSavedItem(SavedItemType.pigment, pigment.id);
        return Scaffold(
          appBar: AppBar(
            title: const Text('Color Encyclopedia'),
            actions: [
              IconButton(
                tooltip: isSaved ? 'Remove from collection' : 'Save to collection',
                icon: Icon(isSaved ? Icons.bookmark : Icons.bookmark_border),
                onPressed: () =>
                    controller.toggleSaved(SavedItemType.pigment, pigment.id),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
            children: [
              Container(
                height: 180,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(
                    colors: [
                      pigment.color,
                      pigment.color.withValues(alpha: 0.55),
                      scheme.surface,
                    ],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.28),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'WORLD COLOR ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        pigment.name,
                        style: textTheme.headlineSmall?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        pigment.historicalName,
                        style: textTheme.bodyMedium?.copyWith(
                          color: Colors.white.withValues(alpha: 0.92),
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              if (scannedColor != null) ...[
                const SizedBox(height: 12),
                _ScannedMatchCard(
                  scannedColor: scannedColor!,
                  pigment: pigment,
                ),
              ],
              const SizedBox(height: 14),
              SwatchStrip(
                colors: [
                  pigment.color,
                  ...pigment.pairingIds
                      .map((id) => findPigmentById(id)?.color)
                      .whereType<Color>(),
                ],
                height: 10,
                radius: 8,
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  _Meta(label: pigment.hexCode),
                  _Meta(label: pigment.family),
                  _Meta(label: pigment.origin),
                  _Meta(label: pigment.era),
                  _Meta(label: pigment.lightfastness),
                  _Meta(label: pigment.opacity),
                ],
              ),
              const SizedBox(height: 18),
              _Section(
                title: 'Meaning',
                icon: Icons.favorite_border,
                body: pigment.meaning,
              ),
              _Section(
                title: 'History & Origin',
                icon: Icons.public_outlined,
                body:
                    '${pigment.description}\n\nOrigin: ${pigment.origin}. Era: ${pigment.era}.',
              ),
              _Section(
                title: 'Cultural Significance',
                icon: Icons.account_balance_outlined,
                body: pigment.culturalSignificance,
              ),
              _Section(
                title: 'Artistic Uses',
                icon: Icons.brush_outlined,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    for (final use in pigment.artisticUses)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(
                              Icons.check_circle_outline,
                              size: 18,
                              color: scheme.primary,
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Text(
                                use,
                                style: textTheme.bodyMedium
                                    ?.copyWith(height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),
              ),
              _Section(
                title: 'Conservation & Handling',
                icon: Icons.shield_outlined,
                body: pigment.handlingNote,
              ),
              if (savedItem != null && savedItem.note.isNotEmpty)
                Container(
                  margin: const EdgeInsets.only(top: 6),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text(
                    'Your note: ${savedItem.note}',
                    style: textTheme.bodySmall,
                  ),
                ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: GradientButton.icon(
                  onPressed: () =>
                      controller.toggleSaved(SavedItemType.pigment, pigment.id),
                  icon: isSaved ? Icons.bookmark : Icons.bookmark_border,
                  label: isSaved ? 'Saved to Collection' : 'Save to Collection',
                ),
              ),
              const SizedBox(height: 10),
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
                label: const Text('Add Study Note'),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _ScannedMatchCard extends StatelessWidget {
  const _ScannedMatchCard({required this.scannedColor, required this.pigment});
  final Color scannedColor;
  final Pigment pigment;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    String hex(Color c) =>
        '#${(c.toARGB32() & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            _swatch(scannedColor, 'Scanned'),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 10),
              child: Icon(Icons.arrow_forward_rounded),
            ),
            _swatch(pigment.color, 'Match'),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Scanned color match',
                    style: text.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  Text(
                    '${hex(scannedColor)}  →  ${pigment.name}',
                    style: text.bodySmall
                        ?.copyWith(color: scheme.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _swatch(Color c, String label) {
    return Column(
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: c,
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 10)),
      ],
    );
  }
}

class _Meta extends StatelessWidget {
  const _Meta({required this.label});
  final String label;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Theme.of(context)
            .colorScheme
            .surfaceContainerHighest
            .withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Theme.of(context).colorScheme.outlineVariant),
      ),
      child: Text(
        label,
        style: Theme.of(context)
            .textTheme
            .labelSmall
            ?.copyWith(fontWeight: FontWeight.w600),
      ),
    );
  }
}

class _Section extends StatelessWidget {
  const _Section({required this.title, required this.icon, this.body, this.child});
  final String title;
  final IconData icon;
  final String? body;
  final Widget? child;
  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Icon(icon, size: 18, color: scheme.primary),
                  const SizedBox(width: 8),
                  Text(
                    title,
                    style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              if (body != null)
                Text(
                  body!,
                  style: text.bodyMedium
                      ?.copyWith(height: 1.5, color: scheme.onSurface),
                ),
              ?child,
            ],
          ),
        ),
      ),
    );
  }
}
