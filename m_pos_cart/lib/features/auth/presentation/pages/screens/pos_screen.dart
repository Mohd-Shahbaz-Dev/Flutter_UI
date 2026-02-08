import 'package:flutter/material.dart';
import 'package:m_pos_cart/core/widgets/Item_list.dart';
import 'package:m_pos_cart/core/widgets/cart_model.dart';
import 'package:m_pos_cart/core/widgets/logo_widget.dart';
import 'package:m_pos_cart/core/widgets/product_model.dart';
import 'package:m_pos_cart/features/auth/presentation/widgets/cart_panel.dart';
import 'package:m_pos_cart/features/auth/presentation/widgets/menu_category.dart';
import 'package:m_pos_cart/features/auth/presentation/widgets/product_grid.dart';


class PosScreen extends StatefulWidget {
  const PosScreen({super.key});

  @override
  State<PosScreen> createState() => _PosScreenState();
}

class _PosScreenState extends State<PosScreen> {
  String selectedCategory = 'all';
  final List<CartItem> cartItems = [];

  List<Product> get filteredProducts {
    if (selectedCategory == 'all') return allProducts;
    return allProducts
        .where((p) => p.category == selectedCategory)
        .toList();
  }

  void addToCart(Product product) {
    final index =
        cartItems.indexWhere((e) => e.product.name == product.name);

    setState(() {
      if (index >= 0) {
        cartItems[index].quantity++;
      } else {
        cartItems.add(CartItem(product: product));
      }
    });
  }

  void increaseQty(CartItem item) {
    setState(() => item.quantity++);
  }

  void decreaseQty(CartItem item) {
    setState(() {
      if (item.quantity > 1) {
        item.quantity--;
      } else {
        cartItems.remove(item);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      body: Column(
        children: [
          // ================= HEADER =================
          Container(
            height: 70,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            color: Colors.white,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// LEFT → LOGO
                const LogoWidget(),

                /// RIGHT → ICON BUTTONS
                Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.language),
                      onPressed: () {},
                    ),
                    IconButton(
                      icon: const Icon(Icons.settings),
                      onPressed: () {},
                    ),
                  ],
                ),
              ],
            ),
          ),

          // ================= ORIGINAL POS SCREEN =================
          Expanded(
            child: Row(
              children: [
                /// LEFT SIDE → PRODUCTS
                Expanded(
                  flex: 3,
                  child: Column(
                    children: [
                      MenuCategoryRow(
                        onChanged: (category) {
                          setState(() => selectedCategory = category);
                        },
                      ),
                      Expanded(
                        child: ProductGrid(
                          products: filteredProducts,
                          onAdd: addToCart,
                        ),
                      ),
                    ],
                  ),
                ),

                /// RIGHT SIDE → CART
                Expanded(
                  flex: 1,
                  child: CartPanel(
                    items: cartItems,
                    onAdd: increaseQty,
                    onRemove: decreaseQty,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}