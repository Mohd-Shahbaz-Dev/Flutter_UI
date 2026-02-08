import 'package:m_pos_cart/core/widgets/product_model.dart';



class CartItem {
  final Product product;
  int quantity;

  CartItem({required this.product, this.quantity = 1});
}

