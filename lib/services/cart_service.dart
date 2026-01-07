import '../models/product.dart';

class CartService {
  static final List<Product> _items = [];

  static List<Product> get items => _items;

  static double get totalPrice =>
      _items.fold(0.0, (sum, e) => sum + e.price * e.quantity);

  /// Add [product] to cart. [quantity] defaults to 1. When adding a new item
  /// we create a copy to avoid mutating the original product instance used
  /// elsewhere in the app.
  static void add(Product product, {int quantity = 1}) {
    final index = _items.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(quantity: _items[index].quantity + quantity);
    } else {
      _items.add(product.copyWith(quantity: quantity));
    }
  }

  static void remove(Product product) {
    _items.removeWhere((p) => p.id == product.id);
  }

  static void clear() {
    _items.clear();
  }
}
