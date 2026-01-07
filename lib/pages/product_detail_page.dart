import 'package:flutter/material.dart';
import 'package:web_shop/models/product.dart';
import '../services/cart_service.dart';

class ProductDetailPage extends StatelessWidget {
  final Map product;

  const ProductDetailPage({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Product Detail'),
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Image.network(
                      product['image'],
                      height: 250,
                      fit: BoxFit.contain,
                      errorBuilder: (_, __, ___) =>
                          const Icon(Icons.image_not_supported, size: 80),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    product['title'],
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '\$${product['price']}',
                    style: const TextStyle(
                      fontSize: 22,
                      color: Color.fromARGB(255, 252, 4, 4),
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(product['description']),
                ],
              ),
            ),
          ),

          // ADD TO CART
          Padding(
            padding: const EdgeInsets.all(16),
            child: SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.add_shopping_cart),
                label: const Text('Add to cart'),
                onPressed: () {
                  final p = Product.fromJson(Map<String, dynamic>.from(product));

                  showModalBottomSheet<void>(
                    context: context,
                    builder: (ctx) {
                      int qty = 1;
                      return StatefulBuilder(builder: (ctx, setState) {
                        return Padding(
                          padding: const EdgeInsets.all(16.0),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Chọn số lượng', style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  IconButton(
                                    icon: const Icon(Icons.remove_circle_outline),
                                    onPressed: () => setState(() { if (qty > 1) qty--; }),
                                  ),
                                  SizedBox(
                                    width: 60,
                                    child: Center(child: Text(qty.toString(), style: const TextStyle(fontSize: 18))),
                                  ),
                                  IconButton(
                                    icon: const Icon(Icons.add_circle_outline),
                                    onPressed: () => setState(() { qty++; }),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton.icon(
                                  icon: const Icon(Icons.add_shopping_cart),
                                  label: const Text('Add to cart'),
                                  onPressed: () {
                                    CartService.add(p, quantity: qty);
                                    Navigator.pop(ctx);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(content: Text('Đã thêm $qty sản phẩm vào giỏ hàng')),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                        );
                      });
                    },
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
