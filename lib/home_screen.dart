import 'package:flutter/material.dart';

import 'cart/cart_screen.dart';
import 'products/list_products_screen.dart';
import 'profile/profile_screen.dart';
import 'cart/cart_service.dart';
import 'settings/settings_screen.dart';

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic>? userData;

  const HomeScreen({super.key, this.userData});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  final CartService _cartService = CartService();

  late final List<Widget> _screens;

  @override
  void initState() {
    super.initState();
    _screens = [
      const ListProductsScreen(),
      const CartScreen(showBackButton: false),
      const SettingsScreen(),
      const ProfileScreen(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _currentIndex, children: _screens),
      bottomNavigationBar: ListenableBuilder(
        listenable: _cartService,
        builder: (context, _) {
          final cartCount = _cartService.totalCount;

          return NavigationBar(
            selectedIndex: _currentIndex,
            onDestinationSelected: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            indicatorColor: const Color(0xFF173D70).withValues(alpha: 0.15),
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.storefront_outlined),
                selectedIcon: Icon(Icons.storefront, color: Color(0xFF173D70)),
                label: 'Sản phẩm',
              ),
              NavigationDestination(
                icon: Badge(
                  label: Text('$cartCount'),
                  isLabelVisible: cartCount > 0,
                  backgroundColor: Colors.redAccent,
                  child: const Icon(Icons.shopping_cart_outlined),
                ),
                selectedIcon: Badge(
                  label: Text('$cartCount'),
                  isLabelVisible: cartCount > 0,
                  backgroundColor: Colors.redAccent,
                  child: const Icon(
                    Icons.shopping_cart,
                    color: Color(0xFF173D70),
                  ),
                ),
                label: 'Giỏ hàng',
              ),
              const NavigationDestination(
                icon: Icon(Icons.settings_outlined),
                selectedIcon: Icon(Icons.settings, color: Color(0xFF173D70)),
                label: 'Cài đặt',
              ),
              const NavigationDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person, color: Color(0xFF173D70)),
                label: 'Hồ sơ',
              ),
            ],
          );
        },
      ),
    );
  }
}
