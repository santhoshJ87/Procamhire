import 'package:flutter/material.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'bookings_list_screen.dart';
import 'profile_screen.dart';

class MainContainer extends StatefulWidget {
  const MainContainer({super.key});

  @override
  State<MainContainer> createState() => _MainContainerState();
}

class _MainContainerState extends State<MainContainer> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    // 4 Pages mattum dhaan list-la irukku. 
    // _pages array-ah build kulla kondu vanthachu so setState access panna mudiyum.
    final List<Widget> _pages = [
      const HomeScreen(),
      const CartScreen(),
      const BookingsListScreen(),
      ProfileScreen(
        onBackToHome: () {
          setState(() {
            _currentIndex = 0; // ⭐ Idhu thaan direct ah Home tab ku maathum
          });
        },
      ),
    ];

    return Scaffold(
      // ⭐ INGA DHAAN REFRESH FIX IRUKKU ⭐
      // IndexedStack-ah remove panniyachu, so ippo page eppovum fresh-ah load aagum.
     body: IndexedStack(
  index: _currentIndex,
  children: _pages,
),

      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 20,
            ),
          ],
        ),
        child: BottomNavigationBar(
          currentIndex: _currentIndex,
          onTap: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          type: BottomNavigationBarType.fixed,
          selectedItemColor: Colors.red, // Active color
          unselectedItemColor: Colors.grey, // Inactive color
          showUnselectedLabels: true,
          backgroundColor: Colors.white,
          elevation: 0,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: "Home",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.shopping_cart_outlined),
              activeIcon: Icon(Icons.shopping_cart),
              label: "Cart",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_today_outlined),
              activeIcon: Icon(Icons.calendar_today),
              label: "Bookings",
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: "Profile",
            ),
          ],
        ),
      ),
    );
  }
}