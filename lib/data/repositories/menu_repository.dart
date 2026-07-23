import '../../models/menu_item_model.dart';

/// Abstraction over where menu items come from.
abstract class MenuRepository {
  Future<List<MenuItemModel>> getMenuItems();
}

/// In-memory fake implementation with mock restaurant menu data.
/// Replace with a real API call, e.g. GET /menu, when the backend is ready.
class FakeMenuRepository implements MenuRepository {
  @override
  Future<List<MenuItemModel>> getMenuItems() async {
    await Future.delayed(const Duration(milliseconds: 700));
    return _mockMenu;
  }

  static final List<MenuItemModel> _mockMenu = [
    const MenuItemModel(
      id: '1',
      name: 'Margherita Pizza',
      description:
          'Classic pizza topped with fresh tomatoes, mozzarella, and basil leaves.',
      imageUrl:
          'https://images.unsplash.com/photo-1574071318508-1cdbab80d002?w=600',
      size: 'Medium (12")',
      price: 12.99,
    ),
    const MenuItemModel(
      id: '2',
      name: 'Grilled Chicken Burger',
      description:
          'Juicy grilled chicken breast with lettuce, tomato, and house sauce.',
      imageUrl:
          'https://images.unsplash.com/photo-1571091718767-18b5b1457add?w=600',
      size: 'Regular',
      price: 9.49,
    ),
    const MenuItemModel(
      id: '3',
      name: 'Caesar Salad',
      description:
          'Crisp romaine lettuce, parmesan, croutons, and Caesar dressing.',
      imageUrl:
          'https://images.unsplash.com/photo-1550304943-4f24f54ddde9?w=600',
      size: 'Large',
      price: 7.99,
    ),
    const MenuItemModel(
      id: '4',
      name: 'Spaghetti Bolognese',
      description: 'Slow-cooked beef ragu tossed with al dente spaghetti.',
      imageUrl:
          'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9?w=600',
      size: 'Regular',
      price: 11.5,
    ),
    const MenuItemModel(
      id: '5',
      name: 'BBQ Beef Ribs',
      description: 'Slow-smoked beef ribs glazed with a smoky BBQ sauce.',
      imageUrl:
          'https://images.unsplash.com/photo-1544025162-d76694265947?w=600',
      size: 'Full Rack',
      price: 18.99,
    ),
    const MenuItemModel(
      id: '6',
      name: 'Chocolate Lava Cake',
      description: 'Warm chocolate cake with a gooey molten center.',
      imageUrl:
          'https://images.unsplash.com/photo-1624353365286-3f8d62daad51?w=600',
      size: 'Single',
      price: 6.25,
    ),
    const MenuItemModel(
      id: '7',
      name: 'Fresh Lemonade',
      description: 'Refreshing homemade lemonade served ice cold.',
      imageUrl:
          'https://images.unsplash.com/photo-1621263764928-df1444c5e859?w=600',
      size: '500ml',
      price: 3.5,
    ),
  ];
}
