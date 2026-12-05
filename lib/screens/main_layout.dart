import 'package:flutter/material.dart';
import '../models/product_model.dart';
import 'home_screen.dart';
import 'cart_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';
import 'contact_screen.dart';

class MainNavigationLayout extends StatefulWidget {
  final Function(bool) onToggleTheme;
  final bool isDark;

  const MainNavigationLayout({
    super.key,
    required this.onToggleTheme,
    required this.isDark,
  });

  @override
  State<MainNavigationLayout> createState() => _MainNavigationLayoutState();
}

class _MainNavigationLayoutState extends State<MainNavigationLayout> {
  int _currentIndex = 0;

  // Shared Cart State
  final List<CartItem> _cart = [];

  // AURA BG Store Catalog
  final List<Product> _products = const [
    Product(
      id: 1,
      title: 'Aura Classic Leather Tote',
      price: 189.00,
      category: 'Tote Bags',
      imageUrl: 'https://images.unsplash.com/photo-1584917865442-de89df76afd3?w=600&auto=format&fit=crop&q=80',
      rating: 4.9,
    ),
    Product(
      id: 2,
      title: 'Milano Quilted Crossbody',
      price: 129.50,
      category: 'Crossbody',
      imageUrl: 'https://images.unsplash.com/photo-1548036328-c9fa89d128fa?w=600&auto=format&fit=crop&q=80',
      rating: 4.8,
    ),
    Product(
      id: 3,
      title: 'Vintage Leather Shoulder Bag',
      price: 145.00,
      category: 'Shoulder Bags',
      imageUrl: 'https://images.unsplash.com/photo-1590874103328-eac38a683ce7?w=600&auto=format&fit=crop&q=80',
      rating: 4.7,
    ),
    Product(
      id: 4,
      title: 'Golden Accent Evening Clutch',
      price: 89.00,
      category: 'Clutches',
      imageUrl: 'https://images.unsplash.com/photo-1566150905458-1bf1fc113f0d?w=600&auto=format&fit=crop&q=80',
      rating: 4.9,
    ),
    Product(
      id: 5,
      title: 'Urban Chic Mini Backpack',
      price: 110.00,
      category: 'Backpacks',
      imageUrl: 'https://images.unsplash.com/photo-1553062407-98eeb64c6a62?w=600&auto=format&fit=crop&q=80',
      rating: 4.6,
    ),
    Product(
      id: 6,
      title: 'Parisian Soft Leather Hobo',
      price: 165.00,
      category: 'Shoulder Bags',
      imageUrl: 'https://images.unsplash.com/photo-1591561954557-26941169b49e?w=600&auto=format&fit=crop&q=80',
      rating: 4.8,
    ),
  ];

  void _addToCart(Product product) {
    setState(() {
      final index = _cart.indexWhere((item) => item.product.id == product.id);
      if (index >= 0) {
        _cart[index].quantity++;
      } else {
        _cart.add(CartItem(product: product));
      }
    });

    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('${product.title} added to your cart!'),
        behavior: SnackBarBehavior.floating,
        duration: const Duration(seconds: 2),
        action: SnackBarAction(
          label: 'View Cart',
          textColor: Colors.amberAccent,
          onPressed: () => setState(() => _currentIndex = 1),
        ),
      ),
    );
  }

  void _updateQuantity(CartItem item, int delta) {
    setState(() {
      item.quantity += delta;
      if (item.quantity <= 0) {
        _cart.remove(item);
      }
    });
  }

  void _removeItem(CartItem item) {
    setState(() {
      _cart.remove(item);
    });
  }

  void _clearCart() {
    setState(() => _cart.clear());
  }

  void _confirmLogout() {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Confirm Logout'),
        content: const Text('Are you sure you want to sign out?'),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
            ),
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pushReplacementNamed(context, '/login');
            },
            child: const Text('Logout'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final primaryColor = theme.colorScheme.primary;
    final isDesktop = MediaQuery.of(context).size.width >= 850;
    final totalCartCount = _cart.fold<int>(0, (sum, item) => sum + item.quantity);

    final screens = [
      HomeScreen(products: _products, onAddToCart: _addToCart),
      CartScreen(
        cartItems: _cart,
        onUpdateQty: _updateQuantity,
        onRemoveItem: _removeItem,
        onCheckout: _clearCart,
        onShopNow: () => setState(() => _currentIndex = 0),
      ),
      const ProfileScreen(),
      SettingsScreen(isDark: widget.isDark, onToggleTheme: widget.onToggleTheme),
      const ContactScreen(),
    ];

    return Scaffold(
      appBar: AppBar(
        elevation: 0.5,
        title: Row(
          children: [
            // Store Logo Circle
            Container(
              height: 38,
              width: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: primaryColor.withOpacity(0.2),
                  width: 1.2,
                ),
              ),
              child: ClipOval(
                child: Image.network(
                  'https://static.vecteezy.com/system/resources/thumbnails/033/324/510/small/women-bag-illustration-logo-vector.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Container(
                    color: primaryColor.withOpacity(0.12),
                    child: Icon(
                      Icons.local_mall_outlined,
                      color: primaryColor,
                      size: 20,
                    ),
                  ),
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Text(
              'AURA BG Store',
              style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 0.8),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'View Cart',
            icon: Badge(
              label: Text('$totalCartCount'),
              isLabelVisible: totalCartCount > 0,
              child: const Icon(Icons.shopping_bag_outlined),
            ),
            onPressed: () => setState(() => _currentIndex = 1),
          ),
          IconButton(
            tooltip: 'Logout',
            icon: const Icon(Icons.logout_rounded),
            onPressed: _confirmLogout,
          ),
          const SizedBox(width: 12),
        ],
      ),
      body: Row(
        children: [
          if (isDesktop)
            NavigationRail(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) => setState(() => _currentIndex = index),
              labelType: NavigationRailLabelType.all,
              leading: const Padding(
                padding: EdgeInsets.symmetric(vertical: 12),
                child: SizedBox(height: 12),
              ),
              destinations: [
                const NavigationRailDestination(
                  icon: Icon(Icons.storefront_outlined),
                  selectedIcon: Icon(Icons.storefront),
                  label: Text('Shop'),
                ),
                NavigationRailDestination(
                  icon: Badge(
                    label: Text('$totalCartCount'),
                    isLabelVisible: totalCartCount > 0,
                    child: const Icon(Icons.shopping_bag_outlined),
                  ),
                  selectedIcon: const Icon(Icons.shopping_bag),
                  label: const Text('Cart'),
                ),
                const NavigationRailDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: Text('Profile'),
                ),
                const NavigationRailDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: Text('Settings'),
                ),
                const NavigationRailDestination(
                  icon: Icon(Icons.headset_mic_outlined),
                  selectedIcon: Icon(Icons.headset_mic),
                  label: Text('Support'),
                ),
              ],
            ),
          Expanded(child: screens[_currentIndex]),
        ],
      ),
      bottomNavigationBar: isDesktop
          ? null
          : NavigationBar(
              selectedIndex: _currentIndex,
              onDestinationSelected: (index) => setState(() => _currentIndex = index),
              destinations: [
                const NavigationDestination(
                  icon: Icon(Icons.storefront_outlined),
                  selectedIcon: Icon(Icons.storefront),
                  label: 'Shop',
                ),
                NavigationDestination(
                  icon: Badge(
                    label: Text('$totalCartCount'),
                    isLabelVisible: totalCartCount > 0,
                    child: const Icon(Icons.shopping_bag_outlined),
                  ),
                  selectedIcon: const Icon(Icons.shopping_bag),
                  label: 'Cart',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.person_outline),
                  selectedIcon: Icon(Icons.person),
                  label: 'Profile',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.settings_outlined),
                  selectedIcon: Icon(Icons.settings),
                  label: 'Settings',
                ),
                const NavigationDestination(
                  icon: Icon(Icons.headset_mic_outlined),
                  selectedIcon: Icon(Icons.headset_mic),
                  label: 'Support',
                ),
              ],
            ),
    );
  }
}