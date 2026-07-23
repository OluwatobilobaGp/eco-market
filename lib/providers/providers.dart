import 'package:flutter_riverpod/flutter_riverpod.dart';
// import 'package:flutter_riverpod/legacy.dart' show StateNotifierProvider;

import '../data/repositories/auth_repository.dart';
import '../data/repositories/menu_repository.dart';
import '../models/menu_item_model.dart';
import '../viewmodels/auth_viewmodel.dart';
import '../viewmodels/menu_viewmodel.dart';


/// Assignment from Mr Eto: Swap the Fake* implementation for a real one here and nothing else

final authRepositoryProvider = Provider<AuthRepository>((ref) {
  return FakeAuthRepository();
});

final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return FakeMenuRepository();
});

/// ---- ViewModel providers ----
final authViewModelProvider = StateNotifierProvider<AuthViewModel, AuthState>((ref) {
  return AuthViewModel(ref.watch(authRepositoryProvider));
});

final menuViewModelProvider = StateNotifierProvider<MenuViewModel, MenuState>((ref) {
  return MenuViewModel(ref.watch(menuRepositoryProvider));
});

/// ---- UI-derived state ----
/// Holds whatever the user has typed into the menu search box.
final menuSearchQueryProvider = StateProvider<String>((ref) => '');

/// Bottom nav bar selected index for the dashboard.
final dashboardIndexProvider = StateProvider<int>((ref) => 0);

/// Derives the filtered menu list from the raw menu state + search query.
/// The View just watches this - no filtering logic lives in the widget.
final filteredMenuProvider = Provider<List<MenuItemModel>>((ref) {
  final menuState = ref.watch(menuViewModelProvider);
  final query = ref.watch(menuSearchQueryProvider).trim().toLowerCase();

  if (query.isEmpty) return menuState.items;

  return menuState.items
      .where((item) => item.name.toLowerCase().contains(query))
      .toList();
});
