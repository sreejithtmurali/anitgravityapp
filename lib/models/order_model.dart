import 'cart_item.dart';

class Order {
  final String customerName;
  final String phone;
  final String address;
  final List<CartItem> items;
  final double totalPrice;

  Order({
    required this.customerName,
    required this.phone,
    required this.address,
    required this.items,
    required this.totalPrice,
  });

  Map<String, dynamic> toJson() {
    return {
      'customerName': customerName,
      'phone': phone,
      'address': address,
      'items': items.map((item) => {
        'productId': item.productId,
        'productName': item.productName,
        'quantity': item.quantity,
        'price': item.price,
      }).toList(),
      'totalPrice': totalPrice,
    };
  }
}
