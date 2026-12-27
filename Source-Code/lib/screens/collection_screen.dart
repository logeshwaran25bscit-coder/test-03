import 'package:material_ui/material_ui.dart';

import '../data/examples_data.dart';
import '../data/guides_data.dart';
import '../data/pigments_data.dart';
import '../models/custom_gradient.dart';
import '../models/saved_item.dart';
import '../services/collection_controller.dart';
import '../widgets/gradient_button.dart';
import '../widgets/gradient_export_sheet.dart';
import '../widgets/pigment_detail_sheet.dart';
import '../widgets/save_note_dialog.dart';
import '../widgets/theme_mode_button.dart';
import 'example_studio_screen.dart';
import 'guide_detail_screen.dart';

class CollectionScreen extends StatefulWidget {
  const CollectionScreen({
    super.key,
    required this.controller,
    required this.onExploreGuides,
    required this.onExploreExamples,
    required this.onOpenGradientStudio,
  });

  final CollectionController controller;
  final VoidCallback onExploreGuides;
  final VoidCallback onExploreExamples;
  final VoidCallback onOpenGradientStudio;

  @override
  State<CollectionScreen> createState() => _CollectionScreenState();
}

class _CollectionScreenState extends State<CollectionScreen> {
  SavedItemType? _filterType;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final allItems = widget.controller.savedItems;
        final visibleItems = _filterType == null
            ? allItems
            : allItems.where((e) => e.type == _filterType).toList();

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              title: const Text('Saved Collection'),
              actions: [ThemeModeButton(controller: widget.controller)],
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Your Heritage Archive',
                              style: textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 12),
                            Row(
                              children: [
                                _StatTile(
                                  count: widget.controller.countByType(
                                    SavedItemType.guide,
                                  ),
                                  label: 'Guides',
                                  color: scheme.primary,
                                ),
                                _StatTile(
                                  count: widget.controller.countByType(
                                    SavedItemType.pigment,
                                  ),
                                  label: 'Pigments',
                                  color: scheme.secondary,
                                ),
                                _StatTile(
                                  count: widget.controller.countByType(
                                    SavedItemType.example,
                                  ),
                                  label: 'Examples',
                                  color: scheme.tertiary,
                                ),
                                _StatTile(
                                  count: widget.controller.customGradients.length,
                                  label: 'Gradients',
                                  color: scheme.primary.withValues(alpha: 0.7),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            label: Text('All (${allItems.length})'),
                            selected: _filterType == null,
                            onSelected: (_) =>
                                setState(() => _filterType = null),
                          ),
                          const SizedBox(width: 8),
                          for (final t in SavedItemType.values) ...[
                            FilterChip(
                              label: Text(
                                '${t.label}s (${widget.controller.countByType(t)})',
                              ),
                              selected: _filterType == t,
                              onSelected: (_) => setState(
                                () => _filterType = _filterType == t ? null : t,
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Expanded(
                                child: Text(
                                  'Custom Gradients',
                                  style: textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                              TextButton.icon(
                                onPressed: widget.onOpenGradientStudio,
                                icon: const Icon(Icons.add, size: 18),
                                label: const Text('Create'),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          if (widget.controller.customGradients.isEmpty)
                            Text(
                              'Build and save your own painting, design, or artwork gradients in the Gradient Studio.',
                              style: textTheme.bodySmall?.copyWith(
                                color: scheme.onSurfaceVariant,
                                height: 1.4,
                              ),
                            )
                          else
                            for (final gradient
                                in widget.controller.customGradients) ...[
                              _GradientRow(
                                gradient: gradient,
                                controller: widget.controller,
                                onOpenStudio: widget.onOpenGradientStudio,
                              ),
                              const SizedBox(height: 8),
                            ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
            if (visibleItems.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.bookmarks_outlined,
                          size: 48,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          allItems.isEmpty
                              ? 'Your collection is empty'
                              : 'No saved items in this filter',
                          style: textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          'Bookmark art coloring guides, mineral pigments, and illustrative examples to keep them ready offline.',
                          textAlign: TextAlign.center,
                          style: textTheme.bodySmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                            height: 1.45,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Wrap(
                          spacing: 10,
                          runSpacing: 8,
                          alignment: WrapAlignment.center,
                          children: [
                            GradientButton(
                              onPressed: widget.onExploreGuides,
                              label: 'Explore Guides',
                              icon: Icons.menu_book_outlined,
                            ),
                            OutlinedButton(
                              onPressed: widget.onExploreExamples,
                              child: const Text('Browse Examples'),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
                sliver: SliverList.separated(
                  itemCount: visibleItems.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 10),
                  itemBuilder: (context, index) {
                    final item = visibleItems[index];
                    return _SavedItemCard(
                      item: item,
                      controller: widget.controller,
                    );
                  },
                ),
              ),
          ],
        );
      },
    );
  }
}

class _StatTile extends StatelessWidget {
  const _StatTile({
    required this.count,
    required this.label,
    required this.color,
  });

  final int count;
  final String label;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Column(
        children: [
          Text(
            '$count',
            style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: color,
                  fontWeight: FontWeight.w800,
                ),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
          ),
        ],
      ),
    );
  }
}

class _SavedItemCard extends StatelessWidget {
  const _SavedItemCard({
    required this.item,
    required this.controller,
  });

  final SavedItem item;
  final CollectionController controller;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    String title = item.id;
    String subtitle = item.type.label;
    Color swatch = scheme.primary;
    VoidCallback? onTap;

    switch (item.type) {
      case SavedItemType.guide:
        final guide = findGuideById(item.id);
        if (guide != null) {
          title = guide.title;
          subtitle = 'Guide • ${guide.origin}';
          swatch = guide.palette.first;
          onTap = () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) =>
                      GuideDetailScreen(guide: guide, controller: controller),
                ),
              );
        }
        break;
      case SavedItemType.pigment:
        final pigment = findPigmentById(item.id);
        if (pigment != null) {
          title = pigment.name;
          subtitle = 'Pigment • ${pigment.hexCode}';
          swatch = pigment.color;
          onTap = () => showPigmentDetailSheet(
                context,
                pigment: pigment,
                controller: controller,
              );
        }
        break;
      case SavedItemType.example:
        final example = findExampleById(item.id);
        if (example != null) {
          title = example.title;
          subtitle = 'Example • ${example.tradition}';
          swatch = example.palette.first;
          onTap = () => Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (_) => ExampleStudioScreen(
                    example: example,
                    controller: controller,
                  ),
                ),
              );
        }
        break;
    }

    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: swatch,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: scheme.outlineVariant),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        Text(
                          subtitle,
                          style: textTheme.labelSmall?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Edit note',
                    icon: const Icon(Icons.edit_note, size: 20),
                    onPressed: () async {
                      final note = await showSaveNoteDialog(
                        context,
                        title: title,
                        initialNote: item.note,
                      );
                      if (note != null) {
                        await controller.updateNote(item.type, item.id, note);
                      }
                    },
                  ),
                  IconButton(
                    tooltip: 'Remove from collection',
                    icon: const Icon(Icons.delete_outline, size: 20),
                    onPressed: () => controller.removeSaved(item.key),
                  ),
                ],
              ),
              if (item.note.isNotEmpty) ...[
                const SizedBox(height: 10),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: scheme.primary.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Text(
                    item.note,
                    style: textTheme.bodySmall?.copyWith(height: 1.4),
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _GradientRow extends StatelessWidget {
  const _GradientRow({
    required this.gradient,
    required this.controller,
    required this.onOpenStudio,
  });

  final CustomGradient gradient;
  final CollectionController controller;
  final VoidCallback onOpenStudio;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onOpenStudio,
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: scheme.surfaceContainerLowest,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: scheme.outlineVariant),
        ),
        child: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                gradient: gradient.toFlutterGradient(),
                borderRadius: BorderRadius.circular(10),
                border: Border.all(color: scheme.outlineVariant),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    gradient.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  Text(
                    gradient.cssStops,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: textTheme.labelSmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Export gradient',
              icon: const Icon(Icons.ios_share_outlined, size: 20),
              onPressed: () => showGradientExportSheet(
                context,
                gradient: gradient,
              ),
            ),
            IconButton(
              tooltip: 'Delete gradient',
              icon: const Icon(Icons.delete_outline, size: 20),
              onPressed: () => controller.deleteGradient(gradient.id),
            ),
          ],
        ),
      ),
    );
  }
}
