import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/providers.dart';
import '../../viewmodels/menu_viewmodel.dart';
import '../widgets/menu_item_card.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final menuState = ref.watch(menuViewModelProvider);
    final filteredItems = ref.watch(filteredMenuProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Our Menu'),
        automaticallyImplyLeading: false,
      ),
      body: RefreshIndicator(
        onRefresh: () => ref.read(menuViewModelProvider.notifier).fetchMenu(),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 4),
              child: TextField(
                onChanged: (value) => ref.read(menuSearchQueryProvider.notifier).state = value,
                decoration: const InputDecoration(
                  hintText: 'Search menu...',
                  prefixIcon: Icon(Icons.search),
                ),
              ),
            ),
            Expanded(child: _buildBody(context, ref, menuState, filteredItems)),
          ],
        ),
      ),
    );
  }

  Widget _buildBody(
    BuildContext context,
    WidgetRef ref,
    MenuState menuState,
    List filteredItems,
  ) {
    if (menuState.status == MenuStatus.loading && menuState.items.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }

    if (menuState.status == MenuStatus.error) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.error_outline, size: 40, color: Colors.redAccent),
              const SizedBox(height: 12),
              Text(menuState.errorMessage ?? 'Something went wrong'),
              const SizedBox(height: 12),
              ElevatedButton(
                onPressed: () => ref.read(menuViewModelProvider.notifier).fetchMenu(),
                child: const Text('Retry'),
              ),
            ],
          ),
        ),
      );
    }

    if (filteredItems.isEmpty) {
      return const Center(child: Text('No menu items found.'));
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      itemCount: filteredItems.length,
      itemBuilder: (context, index) {
        final item = filteredItems[index];
        return MenuItemCard(
          item: item,
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text('${item.name} tapped')),
            );
          },
        );
      },
    );
  }
}
