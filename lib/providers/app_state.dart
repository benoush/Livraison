import 'package:flutter/foundation.dart';
import '../models/product.dart';
import '../models/cart_item.dart';
import '../models/order.dart';
import '../models/store.dart';

class AppState extends ChangeNotifier {
  final Map<int, CartItem> _cartItems = {};
  final List<Order> _orders = [];

  Store? _currentStore;

  // ================= GETTERS =================

  List<CartItem> get cartItems => _cartItems.values.toList();
  List<Order> get orders => _orders;

  int get cartCount => _cartItems.length;

  double get subtotal =>
      _cartItems.values.fold(0.0, (sum, item) => sum + item.subtotal);

  double get deliveryFee =>
      _currentStore?.deliveryFee.toDouble() ?? 0.0;

  double get total => subtotal + deliveryFee;

  Store? get currentStore => _currentStore;

  // ================= CART LOGIC =================

  void addToCart(Product product, Store store) {
    if (_currentStore != null && _currentStore!.id != store.id) {
      throw Exception(
        'Vous ne pouvez commander que dans un seul magasin à la fois',
      );
    }

    if (_cartItems.containsKey(product.id)) {
      _cartItems[product.id]!.quantity++;
    } else {
      _cartItems[product.id] = CartItem(
        product: product,
        storeId: store.id,
        quantity: 1,
      );
      _currentStore = store;
    }

    notifyListeners();
  }

  void removeFromCart(int productId) {
    _cartItems.remove(productId);

    if (_cartItems.isEmpty) {
      _currentStore = null;
    }

    notifyListeners();
  }

  void increaseQuantity(int productId) {
    if (_cartItems.containsKey(productId)) {
      _cartItems[productId]!.quantity++;
      notifyListeners();
    }
  }

  void decreaseQuantity(int productId) {
    if (_cartItems.containsKey(productId)) {
      if (_cartItems[productId]!.quantity > 1) {
        _cartItems[productId]!.quantity--;
      } else {
        removeFromCart(productId);
      }
      notifyListeners();
    }
  }

  void clearCart() {
    _cartItems.clear();
    _currentStore = null;
    notifyListeners();
  }

  // ================= ORDERS =================

  void placeOrder() {
    if (_cartItems.isEmpty || _currentStore == null) return;

    final order = Order(
      id: DateTime.now().millisecondsSinceEpoch,
      items: List.from(_cartItems.values),
      total: total,
      status: 'En préparation',
      date: DateTime.now().toString().substring(0, 16),
      deliveryTime: _currentStore!.deliveryTime,
    );

    _orders.insert(0, order);
    clearCart();
    notifyListeners();
  }

  // ================= HELPERS =================

  int getQuantity(int productId) {
    return _cartItems[productId]?.quantity ?? 0;
  }

  bool isInCart(int productId) {
    return _cartItems.containsKey(productId);
  }
}
