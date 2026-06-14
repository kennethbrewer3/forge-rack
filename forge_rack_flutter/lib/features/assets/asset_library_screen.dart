import 'package:flutter/material.dart';
import 'package:forge_rack_client/forge_rack_client.dart';
import 'package:go_router/go_router.dart';

import '../../app/dependency_registration.dart';
import 'widgets/asset_grid_card.dart';

class AssetLibraryScreen extends StatefulWidget {
  const AssetLibraryScreen({super.key});

  @override
  State<AssetLibraryScreen> createState() => _AssetLibraryScreenState();
}

class _AssetLibraryScreenState extends State<AssetLibraryScreen> {
  final _searchController = TextEditingController();
  PagedResult? _result;
  List<CategoryTreeNode> _categories = [];
  int? _selectedCategoryId;
  String _sortBy = 'createdAt';
  bool _loading = true;
  String? _error;
  int _page = 0;
  static const _pageSize = 24;

  @override
  void initState() {
    super.initState();
    _loadCategories();
    _loadAssets();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadCategories() async {
    try {
      final tree = await appDeps.client.category.getCategoryTree();
      if (mounted) setState(() => _categories = tree);
    } catch (_) {}
  }

  Future<void> _loadAssets({int? page}) async {
    setState(() {
      _loading = true;
      _error = null;
      if (page != null) _page = page;
    });

    try {
      final query = _searchController.text.trim();
      final PagedResult result;
      if (query.isEmpty) {
        result = await appDeps.client.asset.listAssets(
          _page,
          _pageSize,
          _selectedCategoryId,
          _sortBy,
          true,
        );
      } else {
        result = await appDeps.client.asset.searchAssets(
          query,
          _page,
          _pageSize,
          _selectedCategoryId,
          null,
        );
      }
      if (mounted) {
        setState(() {
          _result = result;
          _loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          _error = e.toString();
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final showSidebar = width >= 1100;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Asset Library'),
        actions: [
          PopupMenuButton<String>(
            initialValue: _sortBy,
            onSelected: (value) {
              setState(() => _sortBy = value);
              _loadAssets(page: 0);
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'createdAt', child: Text('Date added')),
              PopupMenuItem(value: 'name', child: Text('Name')),
              PopupMenuItem(value: 'size', child: Text('Size')),
              PopupMenuItem(value: 'views', child: Text('Views')),
            ],
            icon: const Icon(Icons.sort),
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            onPressed: () => _loadAssets(),
          ),
        ],
      ),
      body: Row(
        children: [
          if (showSidebar) SizedBox(width: 240, child: _CategorySidebar(
            categories: _categories,
            selectedId: _selectedCategoryId,
            onSelected: (id) {
              setState(() => _selectedCategoryId = id);
              _loadAssets(page: 0);
            },
          )),
          Expanded(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.all(16),
                  child: SearchBar(
                    controller: _searchController,
                    hintText: 'Search assets...',
                    leading: const Icon(Icons.search),
                    trailing: [
                      if (_searchController.text.isNotEmpty)
                        IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            _loadAssets(page: 0);
                          },
                        ),
                    ],
                    onSubmitted: (_) => _loadAssets(page: 0),
                  ),
                ),
                Expanded(child: _buildBody()),
                if (_result != null && _result!.totalPages > 1)
                  _PaginationBar(
                    page: _result!.page,
                    totalPages: _result!.totalPages,
                    onPageChanged: (p) => _loadAssets(page: p),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    if (_loading) {
      return const Center(child: CircularProgressIndicator());
    }
    if (_error != null) {
      return Center(child: Text(_error!));
    }
    final items = _result?.items ?? [];
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.inventory_2_outlined, size: 64),
            const SizedBox(height: 16),
            const Text('No assets found'),
            const SizedBox(height: 16),
            FilledButton.icon(
              onPressed: () => context.go('/upload'),
              icon: const Icon(Icons.upload),
              label: const Text('Upload assets'),
            ),
          ],
        ),
      );
    }

    return GridView.builder(
      padding: const EdgeInsets.all(16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: MediaQuery.sizeOf(context).width ~/ 220,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ).copyWith(
        crossAxisCount: (MediaQuery.sizeOf(context).width / 220).floor().clamp(2, 6),
      ),
      itemCount: items.length,
      itemBuilder: (context, index) => AssetGridCard(asset: items[index]),
    );
  }
}

class _CategorySidebar extends StatelessWidget {
  const _CategorySidebar({
    required this.categories,
    required this.selectedId,
    required this.onSelected,
  });

  final List<CategoryTreeNode> categories;
  final int? selectedId;
  final ValueChanged<int?> onSelected;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8),
        children: [
          ListTile(
            selected: selectedId == null,
            leading: const Icon(Icons.all_inbox_outlined),
            title: const Text('All assets'),
            onTap: () => onSelected(null),
          ),
          for (final node in categories) _CategoryTile(node: node, selectedId: selectedId, onSelected: onSelected),
        ],
      ),
    );
  }
}

class _CategoryTile extends StatelessWidget {
  const _CategoryTile({
    required this.node,
    required this.selectedId,
    required this.onSelected,
    this.depth = 0,
  });

  final CategoryTreeNode node;
  final int? selectedId;
  final ValueChanged<int?> onSelected;
  final int depth;

  @override
  Widget build(BuildContext context) {
    final id = node.category.id!;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          selected: selectedId == id,
          contentPadding: EdgeInsets.only(left: 16.0 + depth * 16, right: 16),
          title: Text(node.category.name),
          subtitle: Text('${node.assetCount} assets'),
          onTap: () => onSelected(id),
        ),
        for (final child in node.children)
          _CategoryTile(
            node: child,
            selectedId: selectedId,
            onSelected: onSelected,
            depth: depth + 1,
          ),
      ],
    );
  }
}

class _PaginationBar extends StatelessWidget {
  const _PaginationBar({
    required this.page,
    required this.totalPages,
    required this.onPageChanged,
  });

  final int page;
  final int totalPages;
  final ValueChanged<int> onPageChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: page > 0 ? () => onPageChanged(page - 1) : null,
            icon: const Icon(Icons.chevron_left),
          ),
          Text('Page ${page + 1} of $totalPages'),
          IconButton(
            onPressed: page < totalPages - 1 ? () => onPageChanged(page + 1) : null,
            icon: const Icon(Icons.chevron_right),
          ),
        ],
      ),
    );
  }
}

extension on SliverGridDelegateWithFixedCrossAxisCount {
  SliverGridDelegateWithFixedCrossAxisCount copyWith({int? crossAxisCount}) {
    return SliverGridDelegateWithFixedCrossAxisCount(
      crossAxisCount: crossAxisCount ?? this.crossAxisCount,
      crossAxisSpacing: crossAxisSpacing,
      mainAxisSpacing: mainAxisSpacing,
      childAspectRatio: childAspectRatio,
    );
  }
}
