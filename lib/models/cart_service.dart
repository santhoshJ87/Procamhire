class CartService {
  static List<Map<String, dynamic>> items = [];

  static void addToCart(Map<String, dynamic> item) {
    items.add(item);
  }

  static void removeFromCart(int index) {
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
    }
  }

  static double getTotal() {
    double total = 0.0;
    for (var item in items) {
      total += (item['totalAmount'] ?? 0.0);
    }
    return total;
  }
}
