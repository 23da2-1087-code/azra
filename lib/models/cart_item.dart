import 'product.dart';

class CartItem {
  final Product product;
  final int quantity;

  const CartItem({required this.product, required this.quantity});

  double get lineTotal => product.price * quantity;

  factory CartItem.fromMap(Map<String, dynamic> map, String fallbackId) {
    final product = Product.fromMap({
      'id': map['productId'] ?? map['id'] ?? fallbackId,
      'name': map['name'],
      'price': map['price'],
      'imageUrl': map['imageUrl'] ?? map['photoLink'],
      'photoLink': map['photoLink'] ?? map['imageUrl'],
      'category': map['category'],
      'description': map['description'],
    }, fallbackId);

    return CartItem(
      product: product,
      quantity: ((map['quantity'] as num?)?.toInt().clamp(1, 99) ?? 1).toInt(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      ...product.toMap(),
      'productId': product.id,
      'quantity': quantity,
      'lineTotal': lineTotal,
    };
  }
}
