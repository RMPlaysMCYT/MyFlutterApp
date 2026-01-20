import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/item_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/item_card.dart';
import '../home/create_item_screen.dart';

class ItemsScreen extends StatefulWidget {
  const ItemsScreen({Key? key}) : super(key: key);

  @override
  _ItemsScreenState createState() => _ItemsScreenState();
}

class _ItemsScreenState extends State<ItemsScreen> {
  final ScrollController _scrollController = ScrollController();
  bool _isRefreshing = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<ItemProvider>(context, listen: false).loadItems(refresh: true);
    });
    
    _scrollController.addListener(_scrollListener);
  }

  void _scrollListener() {
    if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
      _loadMore();
    }
  }

  Future<void> _loadMore() async {
    final itemProvider = Provider.of<ItemProvider>(context, listen: false);
    if (!itemProvider.isLoading && itemProvider.hasMore) {
      await itemProvider.loadItems();
    }
  }

  Future<void> _refresh() async {
    setState(() => _isRefreshing = true);
    await Provider.of<ItemProvider>(context, listen: false).loadItems(refresh: true);
    setState(() => _isRefreshing = false);
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    final itemProvider = Provider.of<ItemProvider>(context);
    final user = authProvider.user;

    return Scaffold(
      appBar: AppBar(
        title: const Text('All Items'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {
              _showSearchDialog(context, itemProvider);
            },
          ),
          if (user?.isAdmin == true)
            IconButton(
              icon: const Icon(Icons.filter_list),
              onPressed: () {
                _showFilterDialog(context, itemProvider);
              },
            ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _refresh,
        child: _buildContent(itemProvider),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const CreateItemScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildContent(ItemProvider itemProvider) {
    if (itemProvider.isLoading && itemProvider.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (itemProvider.items.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.inventory,
              size: 80,
              color: Colors.grey,
            ),
            const SizedBox(height: 20),
            const Text(
              'No items found',
              style: TextStyle(fontSize: 18, color: Colors.grey),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const CreateItemScreen(),
                  ),
                );
              },
              child: const Text('Create Your First Item'),
            ),
          ],
        ),
      );
    }

    return ListView.builder(
      controller: _scrollController,
      padding: const EdgeInsets.all(16),
      itemCount: itemProvider.items.length + 1,
      itemBuilder: (context, index) {
        if (index < itemProvider.items.length) {
          final item = itemProvider.items[index];
          return ItemCard(item: item);
        } else {
          return itemProvider.hasMore
              ? const Padding(
                  padding: EdgeInsets.symmetric(vertical: 16),
                  child: Center(child: CircularProgressIndicator()),
                )
              : const SizedBox();
        }
      },
    );
  }

  void _showSearchDialog(BuildContext context, ItemProvider itemProvider) {
    String searchQuery = '';
    
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Search Items'),
        content: TextField(
          autofocus: true,
          decoration: const InputDecoration(
            hintText: 'Search by name or description...',
            border: OutlineInputBorder(),
          ),
          onChanged: (value) {
            searchQuery = value;
            itemProvider.setSearchQuery(value);
          },
        ),
        actions: [
          TextButton(
            onPressed: () {
              itemProvider.setSearchQuery('');
              Navigator.pop(context);
            },
            child: const Text('Clear'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog(BuildContext context, ItemProvider itemProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filter Items'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Show All Items'),
              leading: const Icon(Icons.all_inclusive),
              onTap: () {
                // Implement filter logic
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('My Items Only'),
              leading: const Icon(Icons.person),
              onTap: () {
                // Implement filter logic
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('In Stock Only'),
              leading: const Icon(Icons.inventory),
              onTap: () {
                // Implement filter logic
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}