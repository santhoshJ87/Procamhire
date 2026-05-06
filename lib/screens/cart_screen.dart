import 'package:flutter/material.dart';
import '../models/cart_service.dart';
import 'booking_screen.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  void _refreshCart() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          "My Cart",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 24,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 15),
        child: Column(
          children: [
            const SizedBox(height: 10),
            Expanded(
              child: CartService.items.isEmpty
                  ? const Center(
                      child: Text(
                        "No items in cart",
                        style: TextStyle(color: Colors.grey, fontSize: 18),
                      ),
                    )
                  : ListView.builder(
                      itemCount: CartService.items.length,
                      itemBuilder: (context, index) {
                        final item = CartService.items[index];
                        return _largeCartCard(item, index);
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _largeCartCard(Map<String, dynamic> item, int index) {
    // Date formatting logic
    DateTime? start = item['startDate'] != null
        ? DateTime.parse(item['startDate'])
        : null;
    DateTime? end = item['endDate'] != null
        ? DateTime.parse(item['endDate'])
        : null;

    String dateRange = start != null && end != null
        ? "${start.day}/${start.month}/${start.year} - ${end.day}/${end.month}/${end.year}"
        : "No dates selected";

    return GestureDetector(
      onTap: () {
        // Card-ah thotta Booking Screen-ku pogum
        Navigator.of(context, rootNavigator: true)
            .push(
              MaterialPageRoute(
                builder: (context) => BookingScreen(productData: item),
              ),
            )
            .then((_) => _refreshCart());
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 15,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 🖼️ Large Image Section
            Stack(
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(
                    top: Radius.circular(20),
                  ),
                  child: Image.asset(
                    'assets${item['image'] ?? ""}',
                    height: 220,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    errorBuilder: (c, o, s) => Container(
                      height: 220,
                      color: Colors.grey.shade200,
                      child: const Icon(Icons.image_not_supported, size: 50),
                    ),
                  ),
                ),
                // 🗑️ Delete Button Fix
                Positioned(
                  top: 10,
                  right: 10,
                  child: CircleAvatar(
                    backgroundColor: Colors.white.withValues(alpha: 0.9),
                    child: IconButton(
                      icon: const Icon(Icons.delete_outline, color: Colors.red),
                      onPressed: () {
                        CartService.removeFromCart(index);
                        _refreshCart();
                      },
                    ),
                  ),
                ),
              ],
            ),

            // 📝 Details Section
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['name'] ?? "Product Name",
                    style: const TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 12),

                  // 📅 Selected Dates
                  Row(
                    children: [
                      const Icon(
                        Icons.calendar_today,
                        size: 18,
                        color: Colors.blue,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        dateRange,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // ⏳ Total Days
                  Row(
                    children: [
                      const Icon(
                        Icons.timer_outlined,
                        size: 18,
                        color: Colors.orange,
                      ),
                      const SizedBox(width: 10),
                      Text(
                        "${item['totalDays'] ?? 0} Days Rental",
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const Divider(height: 30, thickness: 1),

                  // 💰 Amount at Bottom
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Total Amount",
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                      Text(
                        "₹ ${item['totalAmount'] ?? '0'}",
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
