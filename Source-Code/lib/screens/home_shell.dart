import 'package:material_ui/material_ui.dart';

import '../models/coloring_guide.dart';
import '../services/collection_controller.dart';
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

    return Scaffold(
      body: IndexedStack(index: _selectedIndex, children: screens),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _openTab,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.explore_outlined),
            selectedIcon: Icon(Icons.explore),
            label: 'Discover',
          ),
          NavigationDestination(
            icon: Icon(Icons.menu_book_outlined),
            selectedIcon: Icon(Icons.menu_book),
            label: 'Guide',
          ),
          NavigationDestination(
            icon: Icon(Icons.palette_outlined),
            selectedIcon: Icon(Icons.palette),
            label: 'Examples',
          ),
          NavigationDestination(
            icon: Icon(Icons.bookmarks_outlined),
            selectedIcon: Icon(Icons.bookmarks),
            label: 'Collection',
          ),
        ],
      ),
    );
  }
}
