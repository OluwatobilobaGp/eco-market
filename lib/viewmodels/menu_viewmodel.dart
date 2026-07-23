import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../data/repositories/menu_repository.dart';
import '../models/menu_item_model.dart';

enum MenuStatus { initial, loading, loaded, error }

class MenuState {
  final MenuStatus status;
  final List<MenuItemModel> items;
  final String? errorMessage;

  const MenuState({
    required this.status,
    this.items = const [],
    this.errorMessage,
  });

  factory MenuState.initial() => const MenuState(status: MenuStatus.initial);

  bool get isLoading => status == MenuStatus.loading;

  MenuState copyWith({
    MenuStatus? status,
    List<MenuItemModel>? items,
    String? errorMessage,
  }) {
    return MenuState(
      status: status ?? this.status,
      items: items ?? this.items,
      errorMessage: errorMessage,
    );
  }
}

/// Loads and holds the restaurant's menu items.
class MenuViewModel extends StateNotifier<MenuState> {
  final MenuRepository _menuRepository;

  MenuViewModel(this._menuRepository) : super(MenuState.initial()) {
    fetchMenu();
  }

  Future<void> fetchMenu() async {
    state = state.copyWith(status: MenuStatus.loading);
    try {
      final items = await _menuRepository.getMenuItems();
      state = state.copyWith(status: MenuStatus.loaded, items: items);
    } catch (e) {
      state = state.copyWith(
        status: MenuStatus.error,
        errorMessage: e.toString().replaceFirst('Exception: ', ''),
      );
    }
  }
}
