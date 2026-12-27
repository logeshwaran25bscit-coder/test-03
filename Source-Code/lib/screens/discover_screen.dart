import 'package:material_ui/material_ui.dart';

import '../data/guides_data.dart';
import '../data/pigments_data.dart';
import '../models/coloring_guide.dart';
import '../models/saved_item.dart';
import '../services/collection_controller.dart';
import '../widgets/gradient_button.dart';
import '../widgets/guide_card.dart';
import '../widgets/pigment_detail_sheet.dart';
import '../widgets/theme_mode_button.dart';
import '../widgets/voice_color_sheet.dart';
import 'guide_detail_screen.dart';

class DiscoverScreen extends StatelessWidget {
  const DiscoverScreen({
    super.key,
    required this.controller,
    required this.onOpenGuideCategory,
    required this.onOpenExamples,
    required this.onOpenCameraPicker,
  });

  final CollectionController controller;
  final ValueChanged<GuideCategory?> onOpenGuideCategory;
  final VoidCallback onOpenExamples;
  final VoidCallback onOpenCameraPicker;

  static String _categoryCountLabel(GuideCategory category) {
    final count = curatedGuides.where((g) => g.category == category).length;
    return '$count ${count == 1 ? 'guide' : 'guides'}';
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    final spotlightPigment = curatedPigments.first;
    final featuredGuides = [
      curatedGuides[0],
      curatedGuides[1],
      curatedGuides[2],
    ];

    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final exploredCount = controller.exploredGuideIds.length;
        final totalGuides = curatedGuides.length;
        final progress = totalGuides == 0 ? 0.0 : exploredCount / totalGuides;
        final savedCount = controller.savedItems.length;

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              title: const Row(
                children: [
                  Icon(Icons.auto_awesome_outlined, size: 22),
                  SizedBox(width: 8),
                  Text('Colora'),
                ],
              ),
              actions: [
                IconButton(
                  tooltip: 'Ask about a color (voice)',
                  onPressed: () => VoiceColorSheet.show(context),
                  icon: const Icon(Icons.mic_none_outlined),
                ),
                IconButton(
                  tooltip: 'Live color picker',
                  onPressed: onOpenCameraPicker,
                  icon: const Icon(Icons.colorize_outlined),
                ),
                ThemeModeButton(controller: controller),
              ],
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 28),
              sliver: SliverList.list(
                children: [
                  _HeroBanner(
                    onExploreGuide: () => onOpenGuideCategory(null),
                    onOpenExamples: onOpenExamples,
                  ),
                  const SizedBox(height: 16),
                  _LiveCameraCard(onTap: onOpenCameraPicker),
                  const SizedBox(height: 16),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Heritage Progress',
                                style: textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                '$savedCount saved',
                                style: textTheme.labelMedium?.copyWith(
                                  color: scheme.primary,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 8,
                              backgroundColor: scheme.surfaceContainerHighest,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '$exploredCount of $totalGuides curated guides explored offline',
                            style: textTheme.bodySmall?.copyWith(
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Curated Pathways',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 126,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _PathwayCard(
                          icon: Icons.grain,
                          title: 'Mineral\nPigments',
                          subtitle: _categoryCountLabel(GuideCategory.pigments),
                          accent: const Color(0xFF234E8C),
                          onTap: () =>
                              onOpenGuideCategory(GuideCategory.pigments),
                        ),
                        const SizedBox(width: 12),
                        _PathwayCard(
                          icon: Icons.brush_outlined,
                          title: 'Painterly\nMediums',
                          subtitle: _categoryCountLabel(GuideCategory.mediums),
                          accent: const Color(0xFFB5482A),
                          onTap: () =>
                              onOpenGuideCategory(GuideCategory.mediums),
                        ),
                        const SizedBox(width: 12),
                        _PathwayCard(
                          icon: Icons.account_balance_outlined,
                          title: 'Global\nTraditions',
                          subtitle: _categoryCountLabel(
                            GuideCategory.traditions,
                          ),
                          accent: const Color(0xFFC2882A),
                          onTap: () =>
                              onOpenGuideCategory(GuideCategory.traditions),
                        ),
                        const SizedBox(width: 12),
                        _PathwayCard(
                          icon: Icons.shield_outlined,
                          title: 'Care &\nPreservation',
                          subtitle: _categoryCountLabel(
                            GuideCategory.preservation,
                          ),
                          accent: const Color(0xFF2E6F5E),
                          onTap: () =>
                              onOpenGuideCategory(GuideCategory.preservation),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 22),
                  Text(
                    'Pigment Spotlight',
                    style: textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Card(
                    clipBehavior: Clip.antiAlias,
                    child: InkWell(
                      onTap: () => showPigmentDetailSheet(
                        context,
                        pigment: spotlightPigment,
                        controller: controller,
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration: BoxDecoration(
                                color: spotlightPigment.color,
                                borderRadius: BorderRadius.circular(16),
                              ),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    spotlightPigment.name,
                                    style: textTheme.titleMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                  Text(
                                    '${spotlightPigment.historicalName} • ${spotlightPigment.hexCode}',
                                    style: textTheme.labelSmall?.copyWith(
                                      color: scheme.primary,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    spotlightPigment.description,
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: textTheme.bodySmall?.copyWith(
                                      color: scheme.onSurfaceVariant,
                                      height: 1.35,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Icon(Icons.chevron_right),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 22),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Featured Guides',
                        style: textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      TextButton(
                        onPressed: () => onOpenGuideCategory(null),
                        child: const Text('See all'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  for (final guide in featuredGuides) ...[
                    GuideCard(
                      guide: guide,
                      isSaved: controller.isSaved(
                        SavedItemType.guide,
                        guide.id,
                      ),
                      isExplored: controller.exploredGuideIds.contains(
                        guide.id,
                      ),
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute<void>(
                          builder: (_) => GuideDetailScreen(
                            guide: guide,
                            controller: controller,
                          ),
                        ),
                      ),
                      onToggleSave: () => controller.toggleSaved(
                        SavedItemType.guide,
                        guide.id,
                      ),
                    ),
                    const SizedBox(height: 14),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class _HeroBanner extends StatelessWidget {
  const _HeroBanner({
    required this.onExploreGuide,
    required this.onOpenExamples,
  });

  final VoidCallback onExploreGuide;
  final VoidCallback onOpenExamples;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(24),
      child: SizedBox(
        height: 248,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              'assets/images/hero_pigments.jpg',
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) =>
                  const ColoredBox(color: Color(0xFF234E8C)),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.15),
                    Colors.black.withValues(alpha: 0.8),
                  ],
                ),
              ),
            ),
            Padding(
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
                      color: Colors.white.withValues(alpha: 0.2),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: const Text(
                      'OFFLINE HERITAGE GUIDE',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.0,
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'Discover, understand, and preserve art coloring.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.w800,
                      height: 1.2,
                      letterSpacing: -0.4,
                    ),
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 10,
                    runSpacing: 8,
                    children: [
                      GradientButton.icon(
                        onPressed: onExploreGuide,
                        icon: Icons.menu_book_outlined,
                        label: 'Start reading',
                      ),
                      FilledButton.tonalIcon(
                        onPressed: onOpenExamples,
                        style: FilledButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.9),
                          foregroundColor: const Color(0xFF1E1A17),
                        ),
                        icon: const Icon(Icons.palette_outlined, size: 18),
                        label: const Text('Examples'),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LiveCameraCard extends StatelessWidget {
  const _LiveCameraCard({required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: scheme.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(Icons.colorize_outlined, color: scheme.primary),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Live Color Camera',
                      style: textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      'Point your camera to identify a color and its closest heritage pigment.',
                      style: textTheme.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                        height: 1.35,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.chevron_right),
            ],
          ),
        ),
      ),
    );
  }
}

class _PathwayCard extends StatelessWidget {
  const _PathwayCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return SizedBox(
      width: 136,
      child: Card(
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(icon, color: accent, size: 22),
                const Spacer(),
                Text(
                  title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    height: 1.15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: textTheme.labelSmall?.copyWith(color: accent),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
