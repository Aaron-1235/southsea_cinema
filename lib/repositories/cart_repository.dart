import 'package:southsea_cinema/models/cart_item.dart';

class CartRepository {
  CartRepository._internal();

  static final CartRepository instance = CartRepository._internal();

  final List<CartItem> _items =[];

  List<CartItem> getItems() {
    return List<CartItem>.unmodifiable(_items);
  }

  void addTickets(CartItem item) {
    _items.add(item);
  }

  void removeTickets(int index) {
    if (index >= 0 && index < _items.length) {
      _items.removeAt(index);
    }
  }

  int getTotalTickets() {
    int total = 0;
    for (final CartItem item in _items) {
      total += item.quantity;
    }
    return total;
  }

  int get totalItemCount {
    return getTotalTickets();
  }

  double getSubtotal() {
    double sum = 0.0;
    for (final CartItem item in _items) {
      sum += item.lineTotal;
    }
    return sum;
  }

  double getServiceCharge() {
    if (_items.isEmpty) {
      return 0.0;
    }
    return 1.50;
  }

  double getTotalDue() {
    return getSubtotal() + getServiceCharge();
  }

  void clear() {
    _items.clear();
  }
}