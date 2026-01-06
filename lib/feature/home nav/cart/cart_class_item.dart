import '../../model/product_model.dart';

class CartItem {
  final ProductModel product;
  int quantity=0;

  CartItem({
  required this.product,
  required this.quantity,
  });
}