import 'package:material_ui/material_ui.dart';

import '../models/coloring_guide.dart';
import '../services/collection_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/theme_mode_button.dart';
import 'camera_color_picker_screen.dart';
import 'collection_screen.dart';
import 'discover_screen.dart';
import 'examples_screen.dart';
import 'guide_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.controller});

  final CollectionController controller;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;
  GuideCategory? _pendingCategory;

  void _openGuideCategory(GuideCategory? category) {
    setState(() {
      _pendingCategory = category;
      _selectedIndex = 1;
    });
  }

  void _openTab(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openCameraPicker() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => CameraColorPickerScreen(controller: widget.controller),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final screens = [
      DiscoverScreen(
        controller: widget.controller,
        onOpenGuideCategory: _openGuideCategory,
        onOpenExamples: () => _openTab(2),
        onOpenCameraPicker: _openCameraPicker,
      ),
      GuideScreen(
        controller: widget.controller,
        initialCategory: _pendingCategory,
        onCategoryConsumed: () => _pendingCategory = null,
      ),
      ExamplesScreen(controller: widget.controller),
      CollectionScreen(
        controller: widget.controller,
        onExploreGuides: () => _openTab(1),
        onExploreExamples: () => _openTab(2),
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final extended = constraints.maxWidth >= 900;
        return Scaffold(
          body: Row(
            children: [
              SafeArea(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: scheme.surfaceContainerLowest,
                    border: Border(
                      right: BorderSide(color: scheme.outlineVariant, width: 1),
                    ),
                  ),
                  child: NavigationRail(
                    extended: extended,
                    minWidth: 84,
                    minExtendedWidth: 208,
                    labelType: extended
                        ? null
                        : NavigationRailLabelType.all,
                    backgroundColor: Colors.transparent,
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: _openTab,
                    leading: Padding(
                      padding: EdgeInsets.only(
                        top: 14,
                        bottom: extended ? 20 : 8,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              gradient: AppTheme.primaryGradient,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.palette_outlined,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          if (extended) ...[
                            const SizedBox(width: 12),
                            Text(
                              'Colora',
                              style: Theme.of(context).textTheme.titleLarge
                                  ?.copyWith(
                                    fontWeight: FontWeight.w800,
                                    letterSpacing: -0.5,
                                  ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    trailing: extended
                        ? Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              children: [
                                const SizedBox(width: 12),
                                ThemeModeButton(controller: widget.controller),
                                const Text('Theme'),
                              ],
                            ),
                          )
                        : Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: ThemeModeButton(controller: widget.controller),
                          ),
                    destinations: const [
                      NavigationRailDestination(
                        icon: Icon(Icons.explore_outlined),
                        selectedIcon: Icon(Icons.explore_outlined),
                        label: Text('Discover'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.menu_book_outlined),
                        selectedIcon: Icon(Icons.menu_book_outlined),
                        label: Text('Guide'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.palette_outlined),
                        selectedIcon: Icon(Icons.palette_outlined),
                        label: Text('Examples'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.bookmarks_outlined),
                        selectedIcon: Icon(Icons.bookmarks_outlined),
                        label: Text('Collection'),
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: IndexedStack(index: _selectedIndex, children: screens),
              ),
            ],
          ),
        );
      },
    );
  }
}
