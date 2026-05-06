// lib/models/cart_service.dart

class CartService {
  // Cart items-ah save panna oru list (App run aagura varai idhu memory-la irukkum)
  static List<Map<String, dynamic>> items = [];

  // Item-ah add panra function
  static void addToCart(Map<String, dynamic> item) {
    items.add(item);
  }

  // Item-ah remove panra function (Delete button-kaga)
  static void removeFromCart(int index) {
    if (index >= 0 && index < items.length) {
      items.removeAt(index);
    }
  }

  // Total amount calculate panna
  static double getTotal() {
    double total = 0.0;
    for (var item in items) {
      // Booking screen-la irundhu vara 'totalAmount'-ah add pannudhu
      total += (item['totalAmount'] ?? 0.0);
    }
    return total;
  }
}
