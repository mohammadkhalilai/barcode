import 'package:flutter/material.dart';
import '../models/product.dart';

class ProductScreen extends StatelessWidget {
  final Product product;
  const ProductScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Product Details")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ListTile(title: const Text("Barcode"), subtitle: Text(product.barcode)),
                ListTile(title: const Text("Name"), subtitle: Text(product.name)),
                ListTile(
                  title: const Text("Description"),
                  subtitle: Text(product.description.isEmpty ? "-" : product.description),
                ),
                ListTile(title: const Text("Price"), subtitle: Text(product.price)),
                ListTile(title: const Text("Quantity"), subtitle: Text(product.quantity.toString())),
                ListTile(title: const Text("Created At"), subtitle: Text(product.createdAt)),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
