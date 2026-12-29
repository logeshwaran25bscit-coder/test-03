import 'package:material_ui/material_ui.dart';

import '../models/coloring_guide.dart';
import '../services/auth_controller.dart';
import '../services/collection_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/theme_mode_button.dart';
import 'account_screen.dart';
import 'camera_color_picker_screen.dart';
import 'collection_screen.dart';
import 'color_of_the_day_screen.dart';
import 'discover_screen.dart';
import 'encyclopedia_screen.dart';
import 'gradient_studio_screen.dart';
import 'guide_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.controller,
    required this.authController,
  });

  final CollectionController controller;
  final AuthController authController;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _selectedIndex = 0;
  GuideCategory? _pendingCategory;

  void _openGuideCategory(GuideCategory? category) {
    setState(() {
      _pendingCategory = category;
      _selectedIndex = 3;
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

  void _openAccount() {
    Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => AccountScreen(
          authController: widget.authController,
          collectionController: widget.controller,
        ),
      ),
    );
  }

  Widget _buildAccountEntry(bool extended) {
    return ListenableBuilder(
      listenable: widget.authController,
      builder: (context, _) {
        final scheme = Theme.of(context).colorScheme;
        final avatar = Container(
          width: 34,
          height: 34,
          decoration: BoxDecoration(
            gradient: AppTheme.primaryGradient,
            borderRadius: BorderRadius.circular(12),
          ),
          alignment: Alignment.center,
          child: Text(
            widget.authController.avatarInitials,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w700,
              fontSize: 12,
            ),
          ),
        );

        if (!extended) {
          return Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: Tooltip(
              message: 'Account & login details',
              child: InkWell(
                onTap: _openAccount,
                borderRadius: BorderRadius.circular(12),
                child: Padding(
                  padding: const EdgeInsets.all(2),
                  child: avatar,
                ),
              ),
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.fromLTRB(12, 0, 12, 8),
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: _openAccount,
              borderRadius: BorderRadius.circular(14),
              child: Padding(
                padding: const EdgeInsets.symmetric(vertical: 6),
                child: Row(
                  children: [
                    avatar,
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            widget.authController.displayName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w700,
                              color: scheme.onSurface,
                            ),
                          ),
                          Text(
                            'Account',
                            style: TextStyle(
                              fontSize: 11,
                              color: scheme.onSurfaceVariant,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final screens = [
      EncyclopediaScreen(
        controller: widget.controller,
        onOpenCameraPicker: _openCameraPicker,
        onOpenGradientStudio: () => _openTab(5),
        onOpenColorOfTheDay: () => _openTab(1),
      ),
      ColorOfTheDayScreen(controller: widget.controller),
      DiscoverScreen(
        controller: widget.controller,
        onOpenGuideCategory: _openGuideCategory,
        onOpenExamples: () => _openTab(4),
        onOpenCameraPicker: _openCameraPicker,
      ),
      GuideScreen(
        controller: widget.controller,
        initialCategory: _pendingCategory,
        onCategoryConsumed: () => _pendingCategory = null,
      ),
      CollectionScreen(
        controller: widget.controller,
        onExploreGuides: () => _openTab(3),
        onExploreExamples: _openCameraPicker,
        onOpenGradientStudio: () => _openTab(5),
      ),
      GradientStudioScreen(controller: widget.controller),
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
                        ? Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildAccountEntry(extended),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: Row(
                                  children: [
                                    const SizedBox(width: 12),
                                    ThemeModeButton(
                                        controller: widget.controller),
                                    const Text('Theme'),
                                  ],
                                ),
                              ),
                            ],
                          )
                        : Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildAccountEntry(extended),
                              Padding(
                                padding: const EdgeInsets.only(bottom: 12),
                                child: ThemeModeButton(
                                    controller: widget.controller),
                              ),
                            ],
                          ),
                    destinations: const [
                      NavigationRailDestination(
                        icon: Icon(Icons.public_outlined),
                        selectedIcon: Icon(Icons.public),
                        label: Text('Encyclopedia'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.today_outlined),
                        selectedIcon: Icon(Icons.today),
                        label: Text('Today'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.explore_outlined),
                        selectedIcon: Icon(Icons.explore_outlined),
                        label: Text('Discover'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.menu_book_outlined),
                        selectedIcon: Icon(Icons.menu_book_outlined),
                        label: Text('Guides'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.bookmarks_outlined),
                        selectedIcon: Icon(Icons.bookmarks_outlined),
                        label: Text('Collection'),
                      ),
                      NavigationRailDestination(
                        icon: Icon(Icons.color_lens_outlined),
                        selectedIcon: Icon(Icons.color_lens),
                        label: Text('Gradients'),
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
