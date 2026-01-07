import 'package:flutter_test/flutter_test.dart';
import 'package:web_shop/models/product.dart';
import 'package:web_shop/services/cart_service.dart';

void main() {
  setUp(() {
    CartService.clear();
  });

  test('add product increments quantity when added twice', () {
    final p = Product(
      id: 1,
      title: 'Test',
      price: 10.0,
      description: 'd',
      image: 'i',
      category: 'c',
    );

    CartService.add(p);
    expect(CartService.items.length, 1);
    expect(CartService.items[0].quantity, 1);

    CartService.add(p);
    expect(CartService.items.length, 1);
    expect(CartService.items[0].quantity, 2);
  });

  test('add with quantity parameter increases by that amount', () {
    final p = Product(
      id: 2,
      title: 'Bulk',
      price: 5.0,
      description: '',
      image: '',
      category: '',
    );

    CartService.add(p, quantity: 3);
    expect(CartService.items.length, 1);
    expect(CartService.items[0].quantity, 3);

    CartService.add(p, quantity: 2);
    expect(CartService.items[0].quantity, 5);
  });

  test('totalPrice calculates correctly', () {
    final a = Product(id: 3, title: 'A', price: 2.5, description: '', image: '', category: '');
    final b = Product(id: 4, title: 'B', price: 1.0, description: '', image: '', category: '');

    CartService.add(a, quantity: 2); // 5.0
    CartService.add(b, quantity: 3); // 3.0

    expect(CartService.totalPrice, 8.0);
  });

  test('remove and clear work', () {
    final p = Product(id: 5, title: 'Rem', price: 4.0, description: '', image: '', category: '');
    CartService.add(p);
    expect(CartService.items.isNotEmpty, true);

    CartService.remove(p);
    expect(CartService.items.isEmpty, true);

    CartService.add(p);
    CartService.clear();
    expect(CartService.items.isEmpty, true);
  });
}
