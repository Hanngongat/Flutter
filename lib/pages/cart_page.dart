import 'package:flutter/material.dart';
import '../services/cart_service.dart';

class CartPage extends StatefulWidget {
  const CartPage({super.key});

  @override
  State<CartPage> createState() => _CartPageState();
}

class _CartPageState extends State<CartPage> {
  @override
  Widget build(BuildContext context) {
    final items = CartService.items;
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (_, i) {
          final item = items[i];
          final imageProvider = (item.image.startsWith('http')
                  ? NetworkImage(item.image)
                  : AssetImage(item.image)) as ImageProvider;

          return ListTile(
            leading: CircleAvatar(backgroundImage: imageProvider, radius: 28),
            title: Text(item.title),
            subtitle: Text('Quantity: ${item.quantity}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('\$${(item.price * item.quantity).toStringAsFixed(2)}'),
                const SizedBox(width: 8),
                IconButton(
                  icon: const Icon(Icons.delete),
                  color: Colors.red,
                  onPressed: () {
                    setState(() {
                      CartService.remove(item);
                    });
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
