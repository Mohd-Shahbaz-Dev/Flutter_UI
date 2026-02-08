import 'package:flutter/material.dart';
import 'package:m_pos_cart/core/widgets/product_model.dart';


class ProductGrid extends StatelessWidget {
  final List<Product> products;
  final Function(Product) onAdd;

  const ProductGrid({
    super.key,
    required this.products,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: products.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (context, index) {
        final product = products[index];

        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Column(
            children: [
              Expanded(child: Image.asset(product.image)),
              Text(product.name),
              Text('\$${product.price}'),
              ElevatedButton(
                onPressed: () => onAdd(product),
                child: const Text('Add'),
              ),
            ],
          ),
        );
      },
    );
  }
}
