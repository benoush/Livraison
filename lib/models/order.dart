import 'cart_item.dart';

class Order {
  final int id;
  final List<CartItem> items;
  final double total;
  final String status;
  final String date;
  final String deliveryTime;

  Order({
    required this.id,
    required this.items,
    required this.total,
    required this.status,
    required this.date,
    required this.deliveryTime,
  });
}