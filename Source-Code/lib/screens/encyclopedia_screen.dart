import 'package:material_ui/material_ui.dart';

import '../data/color_of_the_day.dart';
import '../data/pigments_data.dart';
import '../models/pigment.dart';
import '../services/collection_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/theme_mode_button.dart';
import '../widgets/voice_color_sheet.dart';
import 'pigment_encyclopedia_screen.dart';

class EncyclopediaScreen extends StatefulWidget {
  const EncyclopediaScreen({
    super.key,
    required this.controller,
    required this.onOpenCameraPicker,
    required this.onOpenGradientStudio,
    required this.onOpenColorOfTheDay,
  });

  final CollectionController controller;
  final VoidCallback onOpenCameraPicker;
  final VoidCallback onOpenGradientStudio;
  final VoidCallback onOpenColorOfTheDay;

  @override
  State<EncyclopediaScreen> createState() => _EncyclopediaScreenState();
}

class _EncyclopediaScreenState extends State<EncyclopediaScreen> {
  final TextEditingController _search = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _openEntry(Pigment pigment) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PigmentEncyclopediaScreen(
          pigment: pigment,
          controller: widget.controller,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final q = _query.trim().toLowerCase();
    final items = curatedPigments.where((p) {
      if (q.isEmpty) return true;
      final hay = '${p.name} ${p.historicalName} ${p.origin} ${p.meaning} ${p.family} ${p.artisticUses.join(' ')}'.toLowerCase();
      return hay.contains(q);
    }).toList();

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        return CustomScrollView(
          slivers: [
            SliverAppBar(
              pinned: true,
              title: const Text('World Color Encyclopedia'),
              actions: [
                IconButton(
                  tooltip: 'Ask about a color (voice)',
                  onPressed: () => VoiceColorSheet.show(context),
                  icon: const Icon(Icons.mic_none_outlined),
                ),
                ThemeModeButton(controller: widget.controller),
              ],
            ),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              sliver: SliverList.list(
                children: [
                  Container(
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.purple, AppTheme.teal],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(24),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          'AI COLOR SCANNER + ENCYCLOPEDIA',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Scan a color. Discover its story.',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.w800,
                            height: 1.2,
                          ),
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Scan any real-world color and instantly open its history, meaning, origin, and artistic uses.',
                          style: TextStyle(color: Colors.white, height: 1.4),
                        ),
                        const SizedBox(height: 14),
                        FilledButton.icon(
                          onPressed: widget.onOpenCameraPicker,
                          style: FilledButton.styleFrom(
                            backgroundColor: Colors.white,
                            foregroundColor: AppTheme.purpleDeep,
                          ),
                          icon: const Icon(Icons.center_focus_strong),
                          label: const Text('Scan a Color'),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  _buildTodayCard(context, colorOfTheDayFor(DateTime.now()).pigment),
                  const SizedBox(height: 12),
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: widget.onOpenCameraPicker,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                color: scheme.primary.withValues(alpha: 0.12),
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: Icon(Icons.document_scanner_outlined, color: scheme.primary),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('AI Color Scanner', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Point your camera at anything — we’ll identify the color and open its encyclopedia entry.',
                                    style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.35),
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
                  const SizedBox(height: 12),
                  Card(
                    child: InkWell(
                      borderRadius: BorderRadius.circular(24),
                      onTap: widget.onOpenGradientStudio,
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [
                            Container(
                              width: 48,
                              height: 48,
                              decoration: BoxDecoration(
                                gradient: AppTheme.primaryGradient,
                                borderRadius: BorderRadius.circular(14),
                              ),
                              child: const Icon(Icons.color_lens_outlined, color: Colors.white),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Gradient Studio', style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                                  const SizedBox(height: 2),
                                  Text(
                                    'Create custom gradients for paintings, designs, and artwork — then save or export them.',
                                    style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.35),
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
                  const SizedBox(height: 16),
                  TextField(
                    controller: _search,
                    onChanged: (v) => setState(() => _query = v),
                    decoration: InputDecoration(
                      hintText: 'Search colors, meanings, origins, uses...',
                      prefixIcon: const Icon(Icons.search),
                      suffixIcon: _query.isEmpty
                          ? null
                          : IconButton(
                              onPressed: () {
                                _search.clear();
                                setState(() => _query = '');
                              },
                              icon: const Icon(Icons.close),
                            ),
                    ),
                  ),
                  const SizedBox(height: 14),
                  Row(
                    children: [
                      Text('Explore Colors', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      const Spacer(),
                      Text('${items.length} colors', style: text.labelMedium?.copyWith(color: scheme.onSurfaceVariant)),
                    ],
                  ),
                  const SizedBox(height: 10),
                  for (final pigment in items) ...[
                    _EncyclopediaCard(
                      pigment: pigment,
                      onTap: () => _openEntry(pigment),
                    ),
                    const SizedBox(height: 12),
                  ],
                ],
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _buildTodayCard(BuildContext context, Pigment pigment) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: widget.onOpenColorOfTheDay,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: pigment.color,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: scheme.outlineVariant),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Color of the Day', style: text.labelSmall?.copyWith(color: scheme.primary, fontWeight: FontWeight.w700)),
                    const SizedBox(height: 2),
                    Text(pigment.name, style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                    Text(
                      'Today’s meaning, history & interesting facts',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant),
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

class _EncyclopediaCard extends StatelessWidget {
  const _EncyclopediaCard({required this.pigment, required this.onTap});
  final Pigment pigment;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 56,
                height: 56,
                decoration: BoxDecoration(
                  color: pigment.color,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: scheme.outlineVariant),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            pigment.name,
                            style: text.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Text(pigment.hexCode, style: text.labelSmall?.copyWith(color: scheme.primary, fontWeight: FontWeight.w700)),
                      ],
                    ),
                    Text(pigment.historicalName, style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant, fontStyle: FontStyle.italic)),
                    const SizedBox(height: 6),
                    Text(
                      pigment.meaning,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: text.bodySmall?.copyWith(color: scheme.onSurfaceVariant, height: 1.35),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      'Origin: ${pigment.origin}',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: text.labelSmall?.copyWith(color: scheme.onSurfaceVariant),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Icon(Icons.chevron_right, color: scheme.onSurfaceVariant),
            ],
          ),
        ),
      ),
    );
  }
}
