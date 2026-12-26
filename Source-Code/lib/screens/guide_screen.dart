import 'package:material_ui/material_ui.dart';

import '../data/guides_data.dart';
import '../models/coloring_guide.dart';
import '../models/saved_item.dart';
import '../services/collection_controller.dart';
import '../widgets/guide_card.dart';
import '../widgets/theme_mode_button.dart';
import 'guide_detail_screen.dart';

class GuideScreen extends StatefulWidget {
  const GuideScreen({
    super.key,
    required this.controller,
    this.initialCategory,
    this.onCategoryConsumed,
  });

  final CollectionController controller;
  final GuideCategory? initialCategory;
  final VoidCallback? onCategoryConsumed;

  @override
  State<GuideScreen> createState() => _GuideScreenState();
}

class _GuideScreenState extends State<GuideScreen> {
  final TextEditingController _searchController = TextEditingController();
  GuideCategory? _selectedCategory;
  String _query = '';

  @override
  void didUpdateWidget(covariant GuideScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialCategory != null &&
        widget.initialCategory != _selectedCategory) {
      _selectedCategory = widget.initialCategory;
      widget.onCategoryConsumed?.call();
    }
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<ColoringGuide> _filtered() {
    final q = _query.trim().toLowerCase();
    return curatedGuides.where((g) {
      if (_selectedCategory != null && g.category != _selectedCategory) {
        return false;
      }
      if (q.isEmpty) return true;
      return g.title.toLowerCase().contains(q) ||
          g.subtitle.toLowerCase().contains(q) ||
          g.origin.toLowerCase().contains(q) ||
          g.glossary.any((term) => term.toLowerCase().contains(q));
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final filtered = _filtered();

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              title: const Text('Art Coloring Guide'),
              actions: [ThemeModeButton(controller: widget.controller)],
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
              sliver: SliverToBoxAdapter(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextField(
                      controller: _searchController,
                      onChanged: (v) => setState(() => _query = v),
                      decoration: InputDecoration(
                        hintText: 'Search pigments, fresco, wasli, terms...',
                        prefixIcon: const Icon(Icons.search),
                        suffixIcon: _query.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.close),
                                onPressed: () {
                                  _searchController.clear();
                                  setState(() => _query = '');
                                },
                              )
                            : null,
                      ),
                    ),
                    const SizedBox(height: 12),
                    SingleChildScrollView(
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: [
                          FilterChip(
                            label: const Text('All'),
                            selected: _selectedCategory == null,
                            onSelected: (_) =>
                                setState(() => _selectedCategory = null),
                          ),
                          const SizedBox(width: 8),
                          for (final category in GuideCategory.values) ...[
                            FilterChip(
                              label: Text(category.label),
                              selected: _selectedCategory == category,
                              onSelected: (_) => setState(
                                () => _selectedCategory =
                                    _selectedCategory == category
                                        ? null
                                        : category,
                              ),
                            ),
                            const SizedBox(width: 8),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${filtered.length} curated ${filtered.length == 1 ? 'entry' : 'entries'}',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: scheme.onSurfaceVariant,
                          ),
                    ),
                  ],
                ),
              ),
            ),
            if (filtered.isEmpty)
              SliverFillRemaining(
                hasScrollBody: false,
                child: Center(
                  child: Padding(
                    padding: const EdgeInsets.all(32),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.search_off_outlined,
                          size: 44,
                          color: scheme.onSurfaceVariant,
                        ),
                        const SizedBox(height: 12),
                        Text(
                          'No matching guides',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'Try clearing your search or selecting another category.',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: scheme.onSurfaceVariant),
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
                  itemCount: filtered.length,
                  separatorBuilder: (_, _) => const SizedBox(height: 14),
                  itemBuilder: (context, index) {
                    final guide = filtered[index];
                    return GuideCard(
                      guide: guide,
                      isSaved: widget.controller.isSaved(
                        SavedItemType.guide,
                        guide.id,
                      ),
                      isExplored: widget.controller.exploredGuideIds.contains(
                        guide.id,
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => GuideDetailScreen(
                            guide: guide,
                            controller: widget.controller,
                          ),
                        ),
                      ),
                      onToggleSave: () => widget.controller.toggleSaved(
                        SavedItemType.guide,
                        guide.id,
                      ),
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
