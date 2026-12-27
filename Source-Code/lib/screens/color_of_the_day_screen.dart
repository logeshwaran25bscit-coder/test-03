import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../data/color_of_the_day.dart';
import '../data/pigments_data.dart';
import '../models/pigment.dart';
import '../models/saved_item.dart';
import '../services/collection_controller.dart';
import '../widgets/gradient_button.dart';
import '../widgets/theme_mode_button.dart';
import 'pigment_encyclopedia_screen.dart';

class ColorOfTheDayScreen extends StatefulWidget {
  const ColorOfTheDayScreen({
    super.key,
    required this.controller,
    this.initialDate,
  });

  final CollectionController controller;
  final DateTime? initialDate;

  @override
  State<ColorOfTheDayScreen> createState() => _ColorOfTheDayScreenState();
}

class _ColorOfTheDayScreenState extends State<ColorOfTheDayScreen> {
  late DateTime _selectedDate;

  @override
  void initState() {
    super.initState();
    final now = DateTime.now();
    _selectedDate = widget.initialDate ?? DateTime(now.year, now.month, now.day);
  }

  void _selectDate(DateTime date) {
    setState(() => _selectedDate = date);
  }

  Future<void> _copyHex(Pigment pigment) async {
    await Clipboard.setData(ClipboardData(text: pigment.hexCode));
    if (!mounted) return;
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('Copied ${pigment.hexCode}')));
  }

  void _openEncyclopedia(Pigment pigment) {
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
    final dateLabel = MaterialLocalizations.of(context).formatFullDate(
      _selectedDate,
    );
    final entry = colorOfTheDayFor(_selectedDate);
    final pigment = entry.pigment;
    final isToday = _selectedDate == colorOfTheDayFor(DateTime.now()).date;
    final window = colorOfTheDayWindow(_selectedDate);

    return ListenableBuilder(
      listenable: widget.controller,
      builder: (context, _) {
        final isSaved = widget.controller.isSaved(
          SavedItemType.pigment,
          pigment.id,
        );
        return Scaffold(
          body: CustomScrollView(
            slivers: [
              SliverAppBar(
                pinned: true,
                title: const Text('Color of the Day'),
                actions: [
                  IconButton(
                    tooltip: isSaved ? 'Remove from collection' : 'Save to collection',
                    onPressed: () => widget.controller.toggleSaved(
                      SavedItemType.pigment,
                      pigment.id,
                    ),
                    icon: Icon(
                      isSaved ? Icons.bookmark : Icons.bookmark_border,
                    ),
                  ),
                  ThemeModeButton(controller: widget.controller),
                ],
              ),
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 28),
                sliver: SliverList.list(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(22),
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            pigment.color,
                            pigment.color.withValues(alpha: 0.68),
                            scheme.surface,
                          ],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                        borderRadius: BorderRadius.circular(24),
                        border: Border.all(color: scheme.outlineVariant),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 5,
                                ),
                                decoration: BoxDecoration(
                                  color: Colors.black.withValues(alpha: 0.28),
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  isToday ? 'TODAY’S COLOR' : 'DAILY COLOR',
                                  style: text.labelSmall?.copyWith(
                                    color: Colors.white,
                                    fontWeight: FontWeight.w700,
                                    letterSpacing: 0.8,
                                  ),
                                ),
                              ),
                              const Spacer(),
                              TextButton.icon(
                                onPressed: () => _copyHex(pigment),
                                style: TextButton.styleFrom(
                                  foregroundColor: Colors.white,
                                ),
                                icon: const Icon(Icons.copy_outlined, size: 16),
                                label: Text(pigment.hexCode),
                              ),
                            ],
                          ),
                          const SizedBox(height: 28),
                          Text(
                            dateLabel,
                            style: text.labelMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.88),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            pigment.name,
                            style: text.displaySmall?.copyWith(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                              letterSpacing: -0.6,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${pigment.historicalName} • ${pigment.origin}',
                            style: text.bodyMedium?.copyWith(
                              color: Colors.white.withValues(alpha: 0.9),
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            pigment.meaning,
                            style: text.bodyMedium?.copyWith(
                              color: Colors.white,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Expanded(
                          child: GradientButton.icon(
                            onPressed: () => _openEncyclopedia(pigment),
                            icon: Icons.menu_book_outlined,
                            label: 'Full Encyclopedia Entry',
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _InfoCard(
                      icon: Icons.auto_awesome_outlined,
                      title: 'Meaning',
                      body: pigment.meaning,
                    ),
                    const SizedBox(height: 12),
                    _InfoCard(
                      icon: Icons.history_edu_outlined,
                      title: 'History & Origin',
                      body:
                          '${pigment.description}\n\n'
                          'Origin: ${pigment.origin} • Era: ${pigment.era}\n\n'
                          '${pigment.culturalSignificance}',
                    ),
                    const SizedBox(height: 12),
                    _InfoCard(
                      icon: Icons.lightbulb_outlined,
                      title: 'Interesting Facts',
                      items: entry.facts,
                    ),
                    const SizedBox(height: 12),
                    _InfoCard(
                      icon: Icons.palette_outlined,
                      title: 'Artistic Uses',
                      items: pigment.artisticUses,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Pairs Beautifully With',
                      style: text.titleSmall?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 76,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: pigment.pairingIds.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final paired = findPigmentById(
                            pigment.pairingIds[index],
                          );
                          if (paired == null) return const SizedBox.shrink();
                          return InkWell(
                            onTap: () => _openEncyclopedia(paired),
                            borderRadius: BorderRadius.circular(16),
                            child: Container(
                              width: 140,
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                color: scheme.surfaceContainerLowest,
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: scheme.outlineVariant),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 34,
                                    height: 34,
                                    decoration: BoxDecoration(
                                      color: paired.color,
                                      borderRadius: BorderRadius.circular(10),
                                      border: Border.all(
                                        color: scheme.outlineVariant,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      paired.name,
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                      style: text.labelSmall?.copyWith(
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 22),
                    Text(
                      'Other Days',
                      style: text.titleMedium?.copyWith(
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'A new heritage color is featured every day, offline.',
                      style: text.bodySmall?.copyWith(
                        color: scheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 10),
                    SizedBox(
                      height: 96,
                      child: ListView.separated(
                        scrollDirection: Axis.horizontal,
                        itemCount: window.length,
                        separatorBuilder: (_, _) => const SizedBox(width: 10),
                        itemBuilder: (context, index) {
                          final day = window[index];
                          final selected = day.date == _selectedDate;
                          return SizedBox(
                            width: 112,
                            child: InkWell(
                              onTap: () => _selectDate(day.date),
                              borderRadius: BorderRadius.circular(16),
                              child: Container(
                                padding: const EdgeInsets.all(10),
                                decoration: BoxDecoration(
                                  color: scheme.surfaceContainerLowest,
                                  borderRadius: BorderRadius.circular(16),
                                  border: Border.all(
                                    color: selected
                                        ? scheme.primary
                                        : scheme.outlineVariant,
                                    width: selected ? 2 : 1,
                                  ),
                                ),
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${day.date.month}/${day.date.day}',
                                      style: text.labelSmall?.copyWith(
                                        color: scheme.onSurfaceVariant,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Expanded(
                                      child: Container(
                                        decoration: BoxDecoration(
                                          color: day.pigment.color,
                                          borderRadius: BorderRadius.circular(
                                            10,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      day.pigment.name,
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: text.labelSmall?.copyWith(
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

class _InfoCard extends StatelessWidget {
  const _InfoCard({
    required this.icon,
    required this.title,
    this.body,
    this.items,
  });

  final IconData icon;
  final String title;
  final String? body;
  final List<String>? items;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    return Card(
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
            if (body != null) ...[
              const SizedBox(height: 10),
              Text(
                body!,
                style: text.bodyMedium?.copyWith(height: 1.5),
              ),
            ],
            if (items != null) ...[
              const SizedBox(height: 10),
              for (final item in items!) ...[
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: scheme.primary,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: Text(
                          item,
                          style: text.bodySmall?.copyWith(height: 1.45),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ],
          ],
        ),
      ),
    );
  }
}
