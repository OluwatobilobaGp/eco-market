/// Represents a single item on the restaurant's menu.
class MenuItemModel {
  final String id;
  final String name;
  final String description;
  final String imageUrl;
  final String size;
  final double price;

  const MenuItemModel({
    required this.id,
    required this.name,
    required this.description,
    required this.imageUrl,
    required this.size,
    this.price = 0.0,
  });
}
