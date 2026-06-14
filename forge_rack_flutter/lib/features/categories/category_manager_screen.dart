import 'package:flutter/material.dart';
import 'package:forge_rack_client/forge_rack_client.dart';

import '../../app/dependency_registration.dart';

class CategoryManagerScreen extends StatefulWidget {
  const CategoryManagerScreen({super.key});

  @override
  State<CategoryManagerScreen> createState() => _CategoryManagerScreenState();
}

class _CategoryManagerScreenState extends State<CategoryManagerScreen> {
  List<CategoryTreeNode> _tree = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() => _loading = true);
    try {
      final tree = await appDeps.client.category.getCategoryTree();
      if (mounted) {
        setState(() {
          _tree = tree;
          _loading = false;
        });
      }
    } catch (_) {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _createCategory({int? parentId}) async {
    final controller = TextEditingController();
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(parentId == null ? 'New category' : 'New subcategory'),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: const InputDecoration(labelText: 'Name'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Create'),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty) return;
    await appDeps.client.category.createCategory(name, parentId);
    _load();
  }

  Future<void> _renameCategory(Category category) async {
    final controller = TextEditingController(text: category.name);
    final name = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rename category'),
        content: TextField(
          controller: controller,
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Cancel')),
          FilledButton(
            onPressed: () => Navigator.pop(context, controller.text.trim()),
            child: const Text('Save'),
          ),
        ],
      ),
    );
    if (name == null || name.isEmpty) return;
    await appDeps.client.category.renameCategory(category.id!, name);
    _load();
  }

  Future<void> _deleteCategory(Category category) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete category?'),
        content: Text('Delete "${category.name}"?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          FilledButton(onPressed: () => Navigator.pop(context, true), child: const Text('Delete')),
        ],
      ),
    );
    if (confirmed != true) return;
    try {
      await appDeps.client.category.deleteCategory(category.id!);
      _load();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(e.toString())),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Categories'),
        actions: [
          IconButton(onPressed: () => _createCategory(), icon: const Icon(Icons.add)),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : _tree.isEmpty
              ? Center(
                  child: FilledButton.icon(
                    onPressed: () => _createCategory(),
                    icon: const Icon(Icons.add),
                    label: const Text('Create first category'),
                  ),
                )
              : ListView(
                  padding: const EdgeInsets.all(8),
                  children: [
                    for (final node in _tree)
                      _CategoryNodeTile(
                        node: node,
                        onAddChild: (id) => _createCategory(parentId: id),
                        onRename: _renameCategory,
                        onDelete: _deleteCategory,
                      ),
                  ],
                ),
    );
  }
}

class _CategoryNodeTile extends StatelessWidget {
  const _CategoryNodeTile({
    required this.node,
    required this.onAddChild,
    required this.onRename,
    required this.onDelete,
    this.depth = 0,
  });

  final CategoryTreeNode node;
  final ValueChanged<int> onAddChild;
  final ValueChanged<Category> onRename;
  final ValueChanged<Category> onDelete;
  final int depth;

  @override
  Widget build(BuildContext context) {
    final category = node.category;
    return Column(
      children: [
        ListTile(
          contentPadding: EdgeInsets.only(left: 8.0 + depth * 20, right: 8),
          title: Text(category.name),
          subtitle: Text('${node.assetCount} assets'),
          trailing: PopupMenuButton<String>(
            onSelected: (action) {
              switch (action) {
                case 'add':
                  onAddChild(category.id!);
                case 'rename':
                  onRename(category);
                case 'delete':
                  onDelete(category);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'add', child: Text('Add subcategory')),
              PopupMenuItem(value: 'rename', child: Text('Rename')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ),
        for (final child in node.children)
          _CategoryNodeTile(
            node: child,
            onAddChild: onAddChild,
            onRename: onRename,
            onDelete: onDelete,
            depth: depth + 1,
          ),
      ],
    );
  }
}
