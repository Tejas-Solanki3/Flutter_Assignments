import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

// ==========================================
// EPICUREAN DESIGN SYSTEM
// ==========================================
class EpicureanTheme {
  static const Color surface = Color(0xFFFBF9F8);
  static const Color surfaceContainer = Color(0xFFEFEDED);
  static const Color surfaceContainerLow = Color(0xFFF5F3F3);
  static const Color surfaceContainerHigh = Color(0xFFE9E8E7);
  static const Color surfaceContainerHighest = Color(0xFFE4E2E2);
  
  static const Color primary = Color(0xFFAB3600);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color primaryContainer = Color(0xFFFF5F1F);
  
  static const Color surfaceVariant = Color(0xFFE4E2E2);

  static const Color primaryFixed = Color(0xFFFFDBCF);
  static const Color onPrimaryFixed = Color(0xFF390C00);

  static const Color onSurface = Color(0xFF1B1C1C);
  static const Color secondary = Color(0xFF5F5E5E);
  static const Color outlineVariant = Color(0xFFE3BFB3);
  
  // NEW: Yellow accent from expanded menu
  static const Color accentYellow = Color(0xFFFACC15);
  static const Color accentYellowHover = Color(0xFFEAB308);
  
  static ThemeData get themeData {
    return ThemeData(
      scaffoldBackgroundColor: surface,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primary,
        primary: primary,
        surface: surface,
        onSurface: onSurface,
      ),
      textTheme: TextTheme(
        displayLarge: GoogleFonts.plusJakartaSans(fontSize: 56, fontWeight: FontWeight.w700, color: onSurface, letterSpacing: -1.0),
        headlineLarge: GoogleFonts.plusJakartaSans(fontSize: 40, fontWeight: FontWeight.w700, color: onSurface, letterSpacing: -0.4),
        headlineMedium: GoogleFonts.plusJakartaSans(fontSize: 32, fontWeight: FontWeight.w600, color: onSurface),
        titleLarge: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.w600, color: onSurface),
        bodyLarge: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w400, color: onSurface),
        bodyMedium: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w400, color: onSurface),
        labelLarge: GoogleFonts.inter(fontSize: 14, fontWeight: FontWeight.w500, color: onSurface, letterSpacing: 0.1),
        labelSmall: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: onSurface, letterSpacing: 0.6),
      ),
    );
  }
}

// ==========================================
// GLOBAL STATE & MOCK DATA
// ==========================================
class AppData {
  static Set<String> favorites = {};
  static List<Map<String, dynamic>> cart = [];
  
  static int get cartItemCount {
    int count = 0;
    for (var item in cart) {
      count += (item['qty'] as int);
    }
    return count;
  }
  
  static final List<Map<String, dynamic>> allFoods = [
    {
      'name': 'L\'Atelier Noir',
      'dish': 'French Contemporary',
      'price': '₹1,599', 
      'image': 'https://images.unsplash.com/photo-1414235077428-338989a2e8c0?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 
      'rating': '4.9', 
      'tags': ['French', 'Fine Dining'],
      'time': '35-45 min',
      'fee': '₹85',
      'scale': r'$$$$',
    },
    {
      'name': 'Osteria Mozza',
      'dish': 'Penne Alfredo Pasta',
      'price': '₹649', 
      'image': 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 
      'rating': '4.8', 
      'tags': ['Italian', 'Pasta'],
      'time': '30-45 min',
      'fee': '₹35',
      'scale': r'$$$',
    },
    {
      'name': 'Nobu Matsuhisa',
      'dish': 'Premium Sushi Platter',
      'price': '₹1,599', 
      'image': 'https://images.unsplash.com/photo-1579871494447-9811cf80d66c?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 
      'rating': '4.9', 
      'tags': ['Sushi', 'Japanese'],
      'time': '25-35 min',
      'fee': '₹49',
      'scale': r'$$$$',
    },
    {
      'name': 'Plant & Pure',
      'dish': 'Vegan Artisan Burger',
      'price': '₹499', 
      'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 
      'rating': '4.7', 
      'tags': ['Vegan', 'Healthy'],
      'time': '20-30 min',
      'fee': '₹29',
      'scale': r'$$',
    },
  ];

  static final List<Map<String, dynamic>> menuItems = [
    {
      'id': '1', 'title': 'Classic Cheeseburger', 'desc': 'Beef patty, cheddar, pickles', 'price': 599.0, 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAvLi8Aa5XNUMG9Pby5Rew5flfzQIR9NfoTMJrb4MfcQzkbP2Zr7xen6dEjxSI_nPHsTB2OiCE-sH8f8GWuOkgX8uT5HapqtoWQNwqB9G0ze29AZiVctp7fUOpKTrzdc5CEmnm5Dvv2P4PjFKSqJZSlCIMP955RkU7Ftlz90r6uFH64D3OLrJ--Yc8qPA0zZyCQQEH0HdUw6B3SBuudSfdR80voJltd1tXIwB5icbERJkAg4rZgTwg6Ng', 'rating': '4.8', 'reviews': '412', 'time': '12-15 min', 'badge': 'Bestseller', 'badgeColor': const Color(0xFFFEF08A), 'badgeText': const Color(0xFF854D0E)
    },
    {
      'id': '2', 'title': 'Pepperoni Supreme', 'desc': 'Loaded pepperoni, mozzarella', 'price': 849.0, 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuAPVSi8YFGp2zmBgs4w2ZGZjoVYeKzu5HuPGWqU2rHEDwzU6IWFkRz8jBXTjoBIgvF7LejTJE0uIT6Hz35iur2KOD1vtSgIbwuOHX7PguKA4Or8Yvem1dVSLUqLTI3tRIzPjlha-739Fxe45Dea4JgZZLwSmVPE-FEiXpIoHyUKP3E7U5Oh2Kwxeu7n4tV-qrhqeshMRG_Oof7qK8Ks4TeEQPcZ6LaWlvxSAaOOs9p3vVLhgtyJIOGphw', 'rating': '4.7', 'reviews': '289', 'time': '20-25 min', 'badge': 'New', 'badgeColor': const Color(0xFFDBEAFE), 'badgeText': const Color(0xFF1E40AF)
    },
    {
      'id': '3', 'title': 'Crispy Wing Box', 'desc': '8pc spicy wings, ranch dip', 'price': 499.0, 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuBNaMph_9LRI1xWhn06XSY8wIDtrwrviA_UIL0biUrS4n8DtPOClXwEadDjPiFdvbJtMKi17HFsRNlYnIj-fcta5L9qbvVuNmoiL_YZ3s4nmcjvP3mktCHY6HyWZe0xIS1PU32Evbzz9umh06aZgfgoHECRDemiEEwvAyfwpd2rumGNLVWbM29M4pxO7OJHFqpGMkv13C0DA0i1MREwDUYxsjyztKSxINGZaFFy15jX7b-5_6Qn5NuDxg', 'rating': '4.6', 'reviews': '102', 'time': '15-18 min', 'badge': null
    },
    {
      'id': '4', 'title': 'Cold Brew Cooler', 'desc': 'Iced cold brew, vanilla foam', 'price': 249.0, 'image': 'https://lh3.googleusercontent.com/aida-public/AB6AXuDHORmjGbO1S_gINRJCmkIW6PYVh0yqFPGxQz9aSW7siBrQwAlwu9bBR16kcIUUDqqGXCvnqZdBxzcxrpU4DGO_WPxsr0MF22vqxckmFxpx2bZz5FoQSSHdjPMdzL5DON6ahTQ9HJ9JZuCCB2duvhCPhs_lEzPinWF9rsxkNzFEVDLKFvWYhQALto5yFYZgYGLFOiapOUtmU97-7fhZoorgN5ZrIZC5aBnhWZRADr0Ojp2uewkEfPYtCw', 'rating': '4.9', 'reviews': '41', 'time': '5-8 min', 'badge': 'Trending', 'badgeColor': const Color(0xFFDCFCE7), 'badgeText': const Color(0xFF166534)
    },
    {
      'id': '5', 'title': 'Artisanal Pepperoni', 'desc': 'Fresh basil, mozzarella, honey drizzle', 'price': 899.0, 'image': 'https://images.unsplash.com/photo-1513104890138-7c749659a591?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 'rating': '4.9', 'reviews': '156', 'time': '18-22 min', 'badge': 'New', 'badgeColor': const Color(0xFFDBEAFE), 'badgeText': const Color(0xFF1E40AF)
    },
    {
      'id': '6', 'title': 'Wagyu Beef Sliders', 'desc': 'Truffle aioli, caramelized onions', 'price': 1249.0, 'image': 'https://images.unsplash.com/photo-1568901346375-23c9450c58cd?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 'rating': '5.0', 'reviews': '88', 'time': '15-20 min', 'badge': 'Bestseller', 'badgeColor': const Color(0xFFFEF08A), 'badgeText': const Color(0xFF854D0E)
    },
    {
      'id': '7', 'title': 'Buffalo Heat Wings', 'desc': 'Extra spicy, blue cheese dip', 'price': 549.0, 'image': 'https://images.unsplash.com/photo-1524114664604-cd8133cd67ad?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 'rating': '4.7', 'reviews': '210', 'time': '12-15 min', 'badge': 'Trending', 'badgeColor': const Color(0xFFDCFCE7), 'badgeText': const Color(0xFF166534)
    },
    {
      'id': '8', 'title': 'Truffle Risotto', 'desc': 'Wild mushrooms, parmesan, truffle oil', 'price': 799.0, 'image': 'https://images.unsplash.com/photo-1473093295043-cdd812d0e601?ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=80', 'rating': '4.8', 'reviews': '64', 'time': '25-30 min', 'badge': null
    },
    {
      'id': '9', 'title': 'Burrata Salad', 'desc': 'Heirloom tomatoes, balsamic glaze', 'price': 649.0, 'image': 'https://images.unsplash.com/photo-1512621776951-a57141f2eefd?ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=80', 'rating': '4.9', 'reviews': '42', 'time': '10-12 min', 'badge': null
    },
    {
      'id': '10', 'title': 'Seared Scallops', 'desc': 'Pea puree, crispy pancetta', 'price': 1499.0, 'image': 'https://images.unsplash.com/photo-1519708227418-c8fd9a32b7a2?ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=80', 'rating': '4.6', 'reviews': '31', 'time': '20-25 min', 'badge': 'New', 'badgeColor': const Color(0xFFDBEAFE), 'badgeText': const Color(0xFF1E40AF)
    },
    {
      'id': '11', 'title': 'Vanilla Cold Brew', 'desc': 'House blend, Madagascar vanilla', 'price': 299.0, 'image': 'https://images.unsplash.com/photo-1461023058943-07fcbe16d735?ixlib=rb-1.2.1&auto=format&fit=crop&w=800&q=80', 'rating': '4.9', 'reviews': '520', 'time': '5-8 min', 'badge': 'Bestseller', 'badgeColor': const Color(0xFFFEF08A), 'badgeText': const Color(0xFF854D0E)
    },
    {
      'id': '12', 'title': 'Mushroom Pasta', 'desc': 'Handmade pasta, creamy sauce', 'price': 749.0, 'image': 'https://images.unsplash.com/photo-1551183053-bf91a1d81141?ixlib=rb-1.2.1&auto=format&fit=crop&w=600&q=80', 'rating': '4.7', 'reviews': '95', 'time': '15-20 min', 'badge': null
    },
  ];
  
  static double get cartTotal {
    double total = 0;
    for (var item in cart) {
      total += (item['price'] as double) * (item['qty'] as int);
    }
    return total;
  }
}

// ==========================================
// APP ROOT
// ==========================================
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Epicurean',
      theme: EpicureanTheme.themeData,
      home: const FullMenuScreen(),
    );
  }
}

// ==========================================
// NAVIGATION WRAPPER (HOME)
// ==========================================
class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  int _currentIndex = 0;

  final List<Widget> _pages = [
    const HomeContentWrapper(),
    const OrdersScreen(),
    const FavoritesScreen(),
    const SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 768;

    return Scaffold(
      appBar: isMobile
          ? AppBar(
              backgroundColor: EpicureanTheme.surface,
              elevation: 1,
              iconTheme: const IconThemeData(color: EpicureanTheme.onSurface),
              title: Text(
                'Epicurean',
                style: GoogleFonts.plusJakartaSans(color: EpicureanTheme.primary, fontWeight: FontWeight.w700, fontSize: 24, letterSpacing: -0.5),
              ),
              centerTitle: true,
              actions: [
                IconButton(
                  icon: const Icon(Icons.shopping_cart_outlined, color: EpicureanTheme.secondary),
                  onPressed: () {},
                ),
              ],
            )
          : null,
      drawer: isMobile ? const Drawer(child: SideMenu()) : null,
      body: Row(
        children: [
          if (!isMobile)
            const SizedBox(
              width: 250,
              child: SideMenu(),
            ),
          Expanded(
            child: isMobile ? _pages[_currentIndex] : const HomeContentWrapper(),
          ),
        ],
      ),
      bottomNavigationBar: isMobile
          ? BottomNavigationBar(
              type: BottomNavigationBarType.fixed,
              backgroundColor: EpicureanTheme.surface,
              currentIndex: _currentIndex,
              selectedItemColor: EpicureanTheme.primary,
              unselectedItemColor: EpicureanTheme.secondary,
              selectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 12),
              unselectedLabelStyle: GoogleFonts.inter(fontWeight: FontWeight.w500, fontSize: 12),
              onTap: (index) {
                setState(() {
                  _currentIndex = index;
                });
              },
              items: const [
                BottomNavigationBarItem(icon: Icon(Icons.explore_outlined), activeIcon: Icon(Icons.explore), label: 'Explore'),
                BottomNavigationBarItem(icon: Icon(Icons.receipt_long_outlined), activeIcon: Icon(Icons.receipt_long), label: 'Orders'),
                BottomNavigationBarItem(icon: Icon(Icons.favorite_outline), activeIcon: Icon(Icons.favorite), label: 'Saved'),
                BottomNavigationBarItem(icon: Icon(Icons.person_outline), activeIcon: Icon(Icons.person), label: 'Profile'),
              ],
            )
          : null,
    );
  }
}

class SideMenu extends StatelessWidget {
  const SideMenu({super.key});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: EpicureanTheme.surfaceContainerLow,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 32),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(color: EpicureanTheme.primary, borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.restaurant_menu, color: Colors.white, size: 20),
                ),
                const SizedBox(width: 12),
                Text(
                  'Epicurean',
                  style: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.w700, color: EpicureanTheme.primary, letterSpacing: -0.5),
                ),
              ],
            ),
          ),
          const SizedBox(height: 48),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text('Categories', style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Text('Curated Cuisines', style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.secondary)),
          ),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              children: [
                const MenuItemLink(icon: Icons.restaurant, title: 'Italian', isActive: true),
                const MenuItemLink(icon: Icons.eco, title: 'Vegan'),
                const MenuItemLink(icon: Icons.set_meal, title: 'Sushi'),
                const MenuItemLink(icon: Icons.lunch_dining, title: 'Burgers'),
                const MenuItemLink(icon: Icons.ramen_dining, title: 'Indian'),
                const MenuItemLink(icon: Icons.bakery_dining, title: 'Bakery'),
                const SizedBox(height: 24),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Text('Management', style: GoogleFonts.plusJakartaSans(fontSize: 14, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)),
                ),
                const SizedBox(height: 8),
                MenuItemLink(icon: Icons.shopping_bag_outlined, title: 'Orders', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const OrdersScreen()))),
                MenuItemLink(icon: Icons.favorite_outline, title: 'Saved Favorites', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const FavoritesScreen()))),
                MenuItemLink(icon: Icons.settings_outlined, title: 'Settings', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen()))),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class MenuItemLink extends StatelessWidget {
  final IconData icon;
  final String title;
  final bool isActive;
  final VoidCallback? onTap;

  const MenuItemLink({super.key, required this.icon, required this.title, this.isActive = false, this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap ?? () {},
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        margin: const EdgeInsets.only(bottom: 4),
        decoration: BoxDecoration(
          color: isActive ? EpicureanTheme.primaryFixed.withValues(alpha: 0.4) : Colors.transparent,
          borderRadius: BorderRadius.circular(8),
          border: isActive ? const Border(left: BorderSide(color: EpicureanTheme.primary, width: 4)) : null,
        ),
        child: Row(
          children: [
            Icon(icon, color: isActive ? EpicureanTheme.primary : EpicureanTheme.secondary, size: 20),
            const SizedBox(width: 16),
            Text(title, style: GoogleFonts.inter(fontWeight: isActive ? FontWeight.w700 : FontWeight.w500, color: isActive ? EpicureanTheme.primary : EpicureanTheme.secondary, fontSize: 14)),
          ],
        ),
      ),
    );
  }
}

// ==========================================
// HOME SCREEN
// ==========================================
class HomeContentWrapper extends StatelessWidget {
  const HomeContentWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    bool isMobile = MediaQuery.of(context).size.width < 768;
    bool isTablet = MediaQuery.of(context).size.width >= 768 && MediaQuery.of(context).size.width < 1024;

    return Scaffold(
      appBar: isMobile ? null : AppBar(
        backgroundColor: EpicureanTheme.surface,
        elevation: 1,
        title: Row(
          children: [
            Text('Explore', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14, color: EpicureanTheme.primary)),
            const SizedBox(width: 24),
            Text('Offers', style: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary)),
            const SizedBox(width: 24),
            Text('Support', style: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutScreen())),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined, color: EpicureanTheme.secondary),
                if (AppData.cartItemCount > 0)
                  Positioned(
                    right: -4, top: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: EpicureanTheme.accentYellow, shape: BoxShape.circle),
                      child: Text('${AppData.cartItemCount}', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
                    ),
                  )
              ],
            ),
          ),
          const SizedBox(width: 16),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: EpicureanTheme.primary,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
                padding: const EdgeInsets.symmetric(horizontal: 24),
                elevation: 0,
              ),
              child: Text('Sign In', style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14)),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero
            Container(
              height: isMobile ? 400 : 500,
              width: double.infinity,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: NetworkImage('https://images.unsplash.com/photo-1550966871-3ed3cdb5ed0c?ixlib=rb-1.2.1&auto=format&fit=crop&w=1600&q=80'),
                  fit: BoxFit.cover,
                ),
              ),
              child: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                    colors: [const Color(0xFF1B1C1C).withValues(alpha: 0.4), const Color(0xFF1B1C1C).withValues(alpha: 0.8)],
                  ),
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 64),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text('Elevated Dining, Delivered.', textAlign: TextAlign.center, style: GoogleFonts.plusJakartaSans(fontSize: isMobile ? 36 : 56, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: -1, height: 1.1)),
                      const SizedBox(height: 24),
                      Text('Experience culinary excellence from the finest local establishments.', textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: isMobile ? 16 : 20, color: EpicureanTheme.surfaceContainer, fontWeight: FontWeight.w300)),
                      const SizedBox(height: 40),
                      Container(
                        constraints: const BoxConstraints(maxWidth: 600),
                        decoration: BoxDecoration(color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(100), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.2), blurRadius: 30, offset: const Offset(0, 10))]),
                        padding: const EdgeInsets.only(left: 20, right: 8, top: 8, bottom: 8),
                        child: Row(
                          children: [
                            const Icon(Icons.location_on, color: EpicureanTheme.primary),
                            const SizedBox(width: 12),
                            Expanded(child: TextField(decoration: InputDecoration(hintText: 'Enter delivery address', hintStyle: GoogleFonts.inter(color: EpicureanTheme.secondary), border: InputBorder.none))),
                            ElevatedButton.icon(
                              onPressed: () {},
                              icon: const Icon(Icons.search, size: 18),
                              label: Text('Find Food', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                              style: ElevatedButton.styleFrom(backgroundColor: EpicureanTheme.primary, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)), padding: EdgeInsets.symmetric(horizontal: isMobile ? 16 : 24, vertical: 16), elevation: 0),
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),

            // Trending Near You
            Padding(
              padding: EdgeInsets.symmetric(horizontal: isMobile ? 24 : 64, vertical: 64),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Trending Near You', style: GoogleFonts.plusJakartaSans(fontSize: isMobile ? 28 : 32, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)),
                            const SizedBox(height: 8),
                            Text('Discover the most sought-after culinary experiences.', style: GoogleFonts.inter(fontSize: 16, color: EpicureanTheme.secondary)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 32),
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: AppData.allFoods.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isMobile ? 1 : isTablet ? 2 : 3,
                      crossAxisSpacing: 32, mainAxisSpacing: 32,
                      childAspectRatio: isMobile ? 1.1 : 1.0,
                    ),
                    itemBuilder: (context, index) {
                      return EpicureanFoodCard(food: AppData.allFoods[index]);
                    },
                  ),
                ],
              ),
            ),
            const SizedBox(height: 64),
          ],
        ),
      ),
    );
  }
}

class EpicureanFoodCard extends StatefulWidget {
  final Map<String, dynamic> food;

  const EpicureanFoodCard({super.key, required this.food});

  @override
  State<EpicureanFoodCard> createState() => _EpicureanFoodCardState();
}

class _EpicureanFoodCardState extends State<EpicureanFoodCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    final foodName = widget.food['name'];
    final bool isFavorite = AppData.favorites.contains(foodName);
    final List<String> tags = List<String>.from(widget.food['tags']);

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: GestureDetector(
        onTap: () {
          // Navigate to NEW Full Menu
          Navigator.push(context, MaterialPageRoute(builder: (_) => const FullMenuScreen()));
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 300),
          decoration: BoxDecoration(
            color: EpicureanTheme.surface,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: _isHovering ? EpicureanTheme.surfaceContainerHigh : Colors.transparent),
            boxShadow: [BoxShadow(color: const Color(0xFF1B1C1C).withValues(alpha: _isHovering ? 0.08 : 0.04), blurRadius: _isHovering ? 50 : 30, offset: Offset(0, _isHovering ? 20 : 10))],
          ),
          clipBehavior: Clip.antiAlias,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                flex: 5,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    AnimatedScale(
                      scale: _isHovering ? 1.05 : 1.0,
                      duration: const Duration(milliseconds: 700), curve: Curves.easeOutQuart,
                      child: Image.network(widget.food['image'], fit: BoxFit.cover),
                    ),
                    Positioned(
                      top: 16, right: 16,
                      child: Material(
                        color: Colors.white.withValues(alpha: 0.9), shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => setState(() => isFavorite ? AppData.favorites.remove(foodName) : AppData.favorites.add(foodName)),
                          child: Padding(padding: const EdgeInsets.all(8.0), child: Icon(isFavorite ? Icons.favorite : Icons.favorite_border, color: isFavorite ? EpicureanTheme.primary : EpicureanTheme.secondary, size: 20)),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 16, left: 16,
                      child: Row(
                        children: tags.map((tag) => Container(
                          margin: const EdgeInsets.only(right: 8), padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.9), borderRadius: BorderRadius.circular(100), border: Border.all(color: EpicureanTheme.outlineVariant)),
                          child: Text(tag, style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)),
                        )).toList(),
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                flex: 4,
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween, crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(foodName, maxLines: 1, overflow: TextOverflow.ellipsis, style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w600, color: _isHovering ? EpicureanTheme.primary : EpicureanTheme.onSurface)),
                                const SizedBox(height: 4),
                                Text(widget.food['dish'], style: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary))
                              ],
                            ),
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                            decoration: BoxDecoration(color: EpicureanTheme.surfaceContainer, borderRadius: BorderRadius.circular(6)),
                            child: Row(children: [const Icon(Icons.star, color: EpicureanTheme.primary, size: 14), const SizedBox(width: 4), Text(widget.food['rating'], style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 12))]),
                          ),
                        ],
                      ),
                      Row(
                        children: [
                          const Icon(Icons.schedule, size: 16, color: EpicureanTheme.secondary), const SizedBox(width: 4),
                          Text(widget.food['time'], style: GoogleFonts.inter(color: EpicureanTheme.secondary, fontSize: 14)), const SizedBox(width: 12),
                          Container(width: 4, height: 4, decoration: const BoxDecoration(color: EpicureanTheme.secondary, shape: BoxShape.circle)), const SizedBox(width: 12),
                          const Icon(Icons.directions_bike, size: 16, color: EpicureanTheme.secondary), const SizedBox(width: 4),
                          Text(widget.food['fee'], style: GoogleFonts.inter(color: EpicureanTheme.secondary, fontSize: 14)), const SizedBox(width: 12),
                          Container(width: 4, height: 4, decoration: const BoxDecoration(color: EpicureanTheme.secondary, shape: BoxShape.circle)), const SizedBox(width: 12),
                          Text(widget.food['scale'], style: GoogleFonts.inter(color: EpicureanTheme.secondary, fontSize: 14)),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ==========================================
// NEW FULL MENU - EXPANDED SELECTION
// ==========================================
class FullMenuScreen extends StatefulWidget {
  const FullMenuScreen({super.key});

  @override
  State<FullMenuScreen> createState() => _FullMenuScreenState();
}

class _FullMenuScreenState extends State<FullMenuScreen> {
  // Filter States
  String _searchQuery = '';
  String _selectedCategory = 'ALL';
  final Set<String> _selectedDietary = {};
  final Set<String> _selectedSpecial = {};
  
  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width >= 1024;
    
    // Apply Filters
    List<Map<String, dynamic>> filteredItems = AppData.menuItems.where((item) {
      final title = item['title'].toString().toLowerCase();
      final desc = item['desc'].toString().toLowerCase();
      final badge = item['badge']?.toString() ?? '';
      
      // Search
      if (_searchQuery.isNotEmpty && !title.contains(_searchQuery.toLowerCase()) && !desc.contains(_searchQuery.toLowerCase())) {
        return false;
      }
      
      // Category
      if (_selectedCategory != 'ALL') {
        bool match = false;
        if (_selectedCategory == 'Pizza' && (title.contains('pizza') || title.contains('pepperoni'))) match = true;
        if (_selectedCategory == 'Chicken' && (title.contains('wing') || title.contains('chicken'))) match = true;
        if (_selectedCategory == 'Drinks' && (title.contains('brew') || title.contains('coffee'))) match = true;
        if (!match) return false;
      }
      
      // Special
      if (_selectedSpecial.isNotEmpty) {
        if (!(_selectedSpecial.contains(badge))) return false;
      }
      
      return true;
    }).toList();
    
    return Scaffold(
      appBar: AppBar(
        backgroundColor: EpicureanTheme.surface, elevation: 1,
        iconTheme: const IconThemeData(color: EpicureanTheme.onSurface),
        title: Text('Epicurean', style: GoogleFonts.plusJakartaSans(color: EpicureanTheme.primary, fontWeight: FontWeight.w700, fontSize: 24, letterSpacing: -0.5)),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutScreen())).then((_) => setState((){})),
            icon: Stack(
              clipBehavior: Clip.none,
              children: [
                const Icon(Icons.shopping_cart_outlined, color: EpicureanTheme.secondary),
                if (AppData.cartItemCount > 0)
                  Positioned(
                    right: -4, top: -4,
                    child: Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(color: EpicureanTheme.accentYellow, shape: BoxShape.circle),
                      child: Text('${AppData.cartItemCount}', style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: Colors.black)),
                    ),
                  )
              ],
            ),
          ),
          const SizedBox(width: 8),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 16),
            child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const CheckoutScreen())).then((_) => setState((){})),
              style: ElevatedButton.styleFrom(
                backgroundColor: EpicureanTheme.accentYellow,
                foregroundColor: Colors.black,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 24),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))
              ),
              child: Text('Order Now', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
            ),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Page Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 48, horizontal: 32),
              decoration: const BoxDecoration(
                color: EpicureanTheme.surfaceContainerLow,
                border: Border(bottom: BorderSide(color: EpicureanTheme.surfaceVariant))
              ),
              child: Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 1440),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Home / Full Menu', style: GoogleFonts.inter(color: EpicureanTheme.secondary, fontSize: 14)),
                      const SizedBox(height: 8),
                      Flex(
                        direction: isDesktop ? Axis.horizontal : Axis.vertical,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: isDesktop ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Full Menu', style: GoogleFonts.plusJakartaSans(fontSize: 40, fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface)),
                              const SizedBox(height: 8),
                              Text('12 premium dishes made fresh to order, delivered to your door', style: GoogleFonts.inter(color: EpicureanTheme.secondary)),
                            ],
                          ),
                          if (!isDesktop) const SizedBox(height: 24),
                          Container(
                            width: isDesktop ? 400 : double.infinity,
                            decoration: BoxDecoration(color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(100), border: Border.all(color: EpicureanTheme.surfaceVariant)),
                            padding: const EdgeInsets.only(left: 16, right: 8, top: 6, bottom: 6),
                            child: Row(
                              children: [
                                const Icon(Icons.search, color: EpicureanTheme.secondary, size: 20),
                                const SizedBox(width: 8),
                                Expanded(child: TextField(
                                  onChanged: (val) => setState(() => _searchQuery = val),
                                  decoration: InputDecoration(hintText: 'Search dishes...', hintStyle: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary), border: InputBorder.none, isDense: true)
                                )),
                                ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(backgroundColor: EpicureanTheme.accentYellow, foregroundColor: Colors.black, elevation: 0, padding: const EdgeInsets.symmetric(horizontal: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), child: Text('Search', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 12)))
                              ],
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
            ),
            
            // Main Content Area
            Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 1440),
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 48),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Left Sidebar (Filters)
                      if (isDesktop)
                        Expanded(
                          flex: 3,
                          child: Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: EpicureanTheme.surfaceContainerHigh), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.02), blurRadius: 10, offset: const Offset(0, 4))]),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Filters', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w700)), InkWell(onTap: () => setState((){ _selectedCategory = 'ALL'; _selectedDietary.clear(); _selectedSpecial.clear(); _searchQuery = ''; }), child: Text('Clear all', style: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary)))]),
                                const SizedBox(height: 24),
                                _buildCategorySection(),
                                const Divider(height: 32),
                                _buildDietarySection(),
                                const Divider(height: 32),
                                _buildSpecialSection(),
                                const SizedBox(height: 24),
                                SizedBox(width: double.infinity, child: ElevatedButton(onPressed: (){}, style: ElevatedButton.styleFrom(backgroundColor: EpicureanTheme.accentYellow, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100))), child: Text('Apply Filters', style: GoogleFonts.inter(fontWeight: FontWeight.w700))))
                              ],
                            ),
                          ),
                        ),
                      if (isDesktop) const SizedBox(width: 32),
                      
                      // Right Grid
                      Expanded(
                        flex: 9,
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text('${filteredItems.length} Menu Items', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface)),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(border: Border.all(color: EpicureanTheme.surfaceVariant), borderRadius: BorderRadius.circular(100)),
                                  child: Row(children: [Text('Sort by: Popular', style: GoogleFonts.inter(fontSize: 14)), const SizedBox(width: 8), const Icon(Icons.keyboard_arrow_down, size: 16)]),
                                )
                              ],
                            ),
                            const SizedBox(height: 24),
                            GridView.builder(
                              shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
                              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: isDesktop ? 3 : (MediaQuery.of(context).size.width > 600 ? 2 : 1),
                                crossAxisSpacing: 24, mainAxisSpacing: 24,
                                childAspectRatio: 0.8,
                              ),
                              itemCount: filteredItems.length,
                              itemBuilder: (context, index) {
                                final item = filteredItems[index];
                                return ExpandedMenuCard(
                                  item: item,
                                  onAdd: () {
                                    setState(() {
                                      bool found = false;
                                      for (var c in AppData.cart) {
                                        if (c['id'] == item['id']) {
                                          c['qty']++; found = true; break;
                                        }
                                      }
                                      if (!found) AppData.cart.add({...item, 'qty': 1});
                                    });
                                    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('${item['title']} added to cart!'), backgroundColor: EpicureanTheme.primary, duration: const Duration(seconds: 1)));
                                  },
                                );
                              },
                            )
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCategorySection() {
    final options = ['ALL', 'Pizza', 'Chicken', 'Drinks'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Category', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 12),
        ...options.map((opt) {
          final isSelected = _selectedCategory == opt;
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () => setState(() => _selectedCategory = opt),
              child: Row(
                children: [
                  Container(width: 20, height: 20, decoration: BoxDecoration(border: Border.all(color: EpicureanTheme.surfaceVariant), borderRadius: BorderRadius.circular(4), color: isSelected ? EpicureanTheme.accentYellow : Colors.transparent), child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.black) : null),
                  const SizedBox(width: 12),
                  Text(opt, style: GoogleFonts.inter(fontSize: 14))
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
  
  Widget _buildDietarySection() {
    final options = ['Veg', 'Non-Veg', 'Spicy'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Dietary', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 12),
        ...options.map((opt) {
          final isSelected = _selectedDietary.contains(opt);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () => setState(() {
                if (isSelected) _selectedDietary.remove(opt);
                else _selectedDietary.add(opt);
              }),
              child: Row(
                children: [
                  Container(width: 20, height: 20, decoration: BoxDecoration(border: Border.all(color: EpicureanTheme.surfaceVariant), borderRadius: BorderRadius.circular(4), color: isSelected ? EpicureanTheme.accentYellow : Colors.transparent), child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.black) : null),
                  const SizedBox(width: 12),
                  Text(opt, style: GoogleFonts.inter(fontSize: 14))
                ],
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _buildSpecialSection() {
    final options = ['Trending', 'Bestseller'];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Special', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 14)),
        const SizedBox(height: 12),
        ...options.map((opt) {
          final isSelected = _selectedSpecial.contains(opt);
          return Padding(
            padding: const EdgeInsets.only(bottom: 8.0),
            child: InkWell(
              onTap: () => setState(() {
                if (isSelected) _selectedSpecial.remove(opt);
                else _selectedSpecial.add(opt);
              }),
              child: Row(
                children: [
                  Container(width: 20, height: 20, decoration: BoxDecoration(border: Border.all(color: EpicureanTheme.surfaceVariant), borderRadius: BorderRadius.circular(4), color: isSelected ? EpicureanTheme.accentYellow : Colors.transparent), child: isSelected ? const Icon(Icons.check, size: 16, color: Colors.black) : null),
                  const SizedBox(width: 12),
                  Text(opt, style: GoogleFonts.inter(fontSize: 14))
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class ExpandedMenuCard extends StatefulWidget {
  final Map<String, dynamic> item;
  final VoidCallback onAdd;

  const ExpandedMenuCard({super.key, required this.item, required this.onAdd});

  @override
  State<ExpandedMenuCard> createState() => _ExpandedMenuCardState();
}

class _ExpandedMenuCardState extends State<ExpandedMenuCard> {
  bool _isHovering = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _isHovering = true),
      onExit: (_) => setState(() => _isHovering = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(16),
          border: Border.all(color: EpicureanTheme.surfaceContainerHigh),
          boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: _isHovering ? 0.08 : 0.02), blurRadius: _isHovering ? 20 : 10, offset: Offset(0, _isHovering ? 8 : 4))]
        ),
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Badges
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                if (widget.item['badge'] != null)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(color: widget.item['badgeColor'], borderRadius: BorderRadius.circular(100)),
                    child: Text(widget.item['badge'], style: GoogleFonts.inter(fontSize: 10, fontWeight: FontWeight.bold, color: widget.item['badgeText'], letterSpacing: 1.0)),
                  )
                else
                  const SizedBox(),
                Icon(Icons.favorite_border, color: EpicureanTheme.secondary, size: 20),
              ],
            ),
            const Spacer(),
            // Image (Centered)
            Center(
              child: AnimatedScale(
                scale: _isHovering ? 1.08 : 1.0, duration: const Duration(milliseconds: 300), curve: Curves.easeOut,
                child: SizedBox(
                  height: 140,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: Image.network(widget.item['image'], fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
            const Spacer(),
            // Details
            Text(widget.item['title'], style: GoogleFonts.plusJakartaSans(fontSize: 16, fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 4),
            Text(widget.item['desc'], style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.secondary), maxLines: 1, overflow: TextOverflow.ellipsis),
            const SizedBox(height: 8),
            Row(
              children: [
                const Icon(Icons.star, color: EpicureanTheme.accentYellow, size: 14), const SizedBox(width: 4),
                Text(widget.item['rating'], style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: EpicureanTheme.accentYellow)),
                Text(' (${widget.item['reviews']})', style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.secondary)),
                const SizedBox(width: 12),
                const Icon(Icons.schedule, color: EpicureanTheme.secondary, size: 14), const SizedBox(width: 4),
                Text(widget.item['time'], style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.secondary)),
              ],
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('₹${widget.item['price'].toInt()}', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface)),
                InkWell(
                  onTap: widget.onAdd,
                  child: Container(
                    width: 32, height: 32, decoration: const BoxDecoration(color: EpicureanTheme.accentYellow, shape: BoxShape.circle),
                    child: const Icon(Icons.add, color: Colors.black, size: 20),
                  ),
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}

// ==========================================
// FULL FLOW: CHECKOUT SCREEN
// ==========================================
class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  String _selectedTime = 'Standard';
  String _selectedPayment = 'Card';

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width >= 1024;

    return Scaffold(
      backgroundColor: EpicureanTheme.surfaceContainerLow,
      appBar: AppBar(
        backgroundColor: EpicureanTheme.surface, elevation: 1,
        automaticallyImplyLeading: false,
        title: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Epicurean', style: GoogleFonts.plusJakartaSans(color: EpicureanTheme.primary, fontWeight: FontWeight.w700, fontSize: 24, letterSpacing: -0.5)),
                TextButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back, color: EpicureanTheme.secondary, size: 16),
                  label: Text('Return to Menu', style: GoogleFonts.inter(color: EpicureanTheme.secondary, fontWeight: FontWeight.w500)),
                )
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 48),
              child: Flex(
                direction: isDesktop ? Axis.horizontal : Axis.vertical,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LEFT COLUMN: Details
                  Expanded(
                    flex: 7,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Checkout', style: GoogleFonts.plusJakartaSans(fontSize: 40, fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface)),
                        const SizedBox(height: 32),
                        
                        // Delivery Details
                        Container(
                          padding: const EdgeInsets.all(32), decoration: BoxDecoration(color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: EpicureanTheme.surfaceContainerHigh), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 30, offset: const Offset(0, 10))]),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(children: [const Icon(Icons.location_on, color: EpicureanTheme.primary), const SizedBox(width: 12), Text('Delivery Details', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface))]),
                                  Text('Edit', style: GoogleFonts.inter(color: EpicureanTheme.primary, fontWeight: FontWeight.w600)),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text('Delivering to', style: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary)),
                                        const SizedBox(height: 4),
                                        Text('123 Luxury Avenue, Apt 4B', style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w500, color: EpicureanTheme.onSurface)),
                                        Text('New York, NY 10001', style: GoogleFonts.inter(fontSize: 16, color: EpicureanTheme.secondary)),
                                        const SizedBox(height: 16),
                                        Container(
                                          padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: EpicureanTheme.surfaceContainerLow, borderRadius: BorderRadius.circular(8), border: Border.all(color: EpicureanTheme.outlineVariant.withValues(alpha: 0.5))),
                                          child: Row(children: [const Icon(Icons.info_outline, size: 16, color: EpicureanTheme.secondary), const SizedBox(width: 8), Text('Leave at the front desk with the concierge.', style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.secondary))]),
                                        )
                                      ],
                                    ),
                                  ),
                                  const SizedBox(width: 24),
                                  Container(
                                    width: 150, height: 120, decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), image: const DecorationImage(image: NetworkImage('https://images.unsplash.com/photo-1524661135-423995f22d0b?ixlib=rb-1.2.1&auto=format&fit=crop&w=400&q=80'), fit: BoxFit.cover)),
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Delivery Time
                        Container(
                          padding: const EdgeInsets.all(32), decoration: BoxDecoration(color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: EpicureanTheme.surfaceContainerHigh), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 30, offset: const Offset(0, 10))]),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [const Icon(Icons.schedule, color: EpicureanTheme.primary), const SizedBox(width: 12), Text('Delivery Time', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface))]),
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => setState(() => _selectedTime = 'Standard'),
                                      child: Container(
                                        padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: _selectedTime == 'Standard' ? EpicureanTheme.primaryFixed.withValues(alpha: 0.2) : Colors.transparent, borderRadius: BorderRadius.circular(8), border: Border.all(color: _selectedTime == 'Standard' ? EpicureanTheme.primary : EpicureanTheme.surfaceContainerHigh, width: 2)),
                                        child: Column(children: [Text('Standard', style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface)), const SizedBox(height: 4), Text('35 - 45 min', style: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary))]),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 16),
                                  Expanded(
                                    child: InkWell(
                                      onTap: () => setState(() => _selectedTime = 'Priority'),
                                      child: Container(
                                        padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: _selectedTime == 'Priority' ? EpicureanTheme.primaryFixed.withValues(alpha: 0.2) : Colors.transparent, borderRadius: BorderRadius.circular(8), border: Border.all(color: _selectedTime == 'Priority' ? EpicureanTheme.primary : EpicureanTheme.surfaceContainerHigh, width: 2)),
                                        child: Column(children: [Text('Priority', style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface)), const SizedBox(height: 4), Text('15 - 25 min', style: GoogleFonts.inter(fontSize: 14, color: EpicureanTheme.secondary)), const SizedBox(height: 4), Text('+₹149', style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.primary, fontWeight: FontWeight.w600))]),
                                      ),
                                    ),
                                  ),
                                ],
                              )
                            ],
                          ),
                        ),
                        const SizedBox(height: 32),

                        // Payment
                        Container(
                          padding: const EdgeInsets.all(32), decoration: BoxDecoration(color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: EpicureanTheme.surfaceContainerHigh), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 30, offset: const Offset(0, 10))]),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(children: [const Icon(Icons.payment, color: EpicureanTheme.primary), const SizedBox(width: 12), Text('Payment Method', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface))]),
                              const SizedBox(height: 24),
                              
                              InkWell(
                                onTap: () => setState(() => _selectedPayment = 'Card'),
                                child: Container(
                                  padding: const EdgeInsets.all(16), margin: const EdgeInsets.only(bottom: 16), decoration: BoxDecoration(color: _selectedPayment == 'Card' ? EpicureanTheme.primaryFixed.withValues(alpha: 0.2) : Colors.transparent, borderRadius: BorderRadius.circular(8), border: Border.all(color: _selectedPayment == 'Card' ? EpicureanTheme.primary : EpicureanTheme.surfaceContainerHigh)),
                                  child: Row(
                                    children: [
                                      // ignore: deprecated_member_use
                                      Radio(value: 'Card', groupValue: _selectedPayment, onChanged: (v) => setState(() => _selectedPayment = v.toString()), activeColor: EpicureanTheme.primary),
                                      Container(width: 48, height: 32, decoration: BoxDecoration(color: EpicureanTheme.surfaceContainer, borderRadius: BorderRadius.circular(4), border: Border.all(color: EpicureanTheme.surfaceContainerHigh)), child: const Icon(Icons.credit_card, color: EpicureanTheme.secondary)),
                                      const SizedBox(width: 16),
                                      Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('•••• •••• •••• 4242', style: GoogleFonts.inter(fontWeight: FontWeight.w500, color: EpicureanTheme.onSurface)), Text('Expires 12/25', style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.secondary))]),
                                    ],
                                  ),
                                ),
                              ),
                              
                              InkWell(
                                onTap: () => setState(() => _selectedPayment = 'Apple'),
                                child: Container(
                                  padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: _selectedPayment == 'Apple' ? EpicureanTheme.primaryFixed.withValues(alpha: 0.2) : Colors.transparent, borderRadius: BorderRadius.circular(8), border: Border.all(color: _selectedPayment == 'Apple' ? EpicureanTheme.primary : EpicureanTheme.surfaceContainerHigh)),
                                  child: Row(
                                    children: [
                                      // ignore: deprecated_member_use
                                      Radio(value: 'Apple', groupValue: _selectedPayment, onChanged: (v) => setState(() => _selectedPayment = v.toString()), activeColor: EpicureanTheme.primary),
                                      Container(width: 48, height: 32, decoration: BoxDecoration(color: Colors.black, borderRadius: BorderRadius.circular(4)), child: Center(child: Text('Pay', style: GoogleFonts.inter(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12)))),
                                      const SizedBox(width: 16),
                                      Text('Apple Pay', style: GoogleFonts.inter(fontWeight: FontWeight.w500, color: EpicureanTheme.onSurface)),
                                    ],
                                  ),
                                ),
                              ),
                              
                              const SizedBox(height: 16),
                              TextButton.icon(onPressed: () {}, icon: const Icon(Icons.add, size: 16), label: const Text('Add New Payment Method'), style: TextButton.styleFrom(foregroundColor: EpicureanTheme.primary, textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600))),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  if (isDesktop) const SizedBox(width: 32),
                  if (!isDesktop) const SizedBox(height: 32),

                  // RIGHT COLUMN: Order Summary
                  Expanded(
                    flex: 5,
                    child: Container(
                      padding: const EdgeInsets.all(32), decoration: BoxDecoration(color: EpicureanTheme.surface, borderRadius: BorderRadius.circular(16), border: Border.all(color: EpicureanTheme.surfaceContainerHigh), boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.04), blurRadius: 30, offset: const Offset(0, 10))]),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Order Summary', style: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)),
                          const SizedBox(height: 16),
                          const Divider(),
                          const SizedBox(height: 16),
                          
                          if (AppData.cart.isEmpty)
                            Center(child: Padding(padding: const EdgeInsets.all(32.0), child: Text("Cart is empty", style: GoogleFonts.inter(color: EpicureanTheme.secondary)))),

                          ...AppData.cart.map((item) => Padding(
                            padding: const EdgeInsets.only(bottom: 24.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(width: 64, height: 64, decoration: BoxDecoration(borderRadius: BorderRadius.circular(8), image: DecorationImage(image: NetworkImage(item['image']), fit: BoxFit.cover))),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item['title'], style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          InkWell(onTap: () {
                                            setState((){
                                              if (item['qty'] > 1) {
                                                item['qty']--;
                                              } else {
                                                AppData.cart.remove(item);
                                              }
                                            });
                                          }, child: Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(border: Border.all(color: EpicureanTheme.surfaceContainerHigh), shape: BoxShape.circle), child: const Icon(Icons.remove, size: 14, color: EpicureanTheme.secondary))),
                                          Padding(padding: const EdgeInsets.symmetric(horizontal: 12), child: Text('${item['qty']}', style: GoogleFonts.inter(fontWeight: FontWeight.w600))),
                                          InkWell(onTap: () {
                                            setState((){ item['qty']++; });
                                          }, child: Container(padding: const EdgeInsets.all(4), decoration: BoxDecoration(border: Border.all(color: EpicureanTheme.surfaceContainerHigh), shape: BoxShape.circle), child: const Icon(Icons.add, size: 14, color: EpicureanTheme.secondary))),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                Text('₹${((item['price'] as double) * (item['qty'] as int)).toStringAsFixed(0)}', style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)),
                              ],
                            ),
                          )),
                          
                          const Divider(),
                          const SizedBox(height: 16),
                          Row(
                            children: [
                              Expanded(child: TextField(decoration: InputDecoration(hintText: 'Promo Code', hintStyle: GoogleFonts.inter(color: EpicureanTheme.secondary), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 0), border: OutlineInputBorder(borderRadius: BorderRadius.circular(8), borderSide: const BorderSide(color: EpicureanTheme.surfaceContainerHigh))))),
                              const SizedBox(width: 8),
                              ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: EpicureanTheme.surfaceContainerHigh, foregroundColor: EpicureanTheme.onSurface, elevation: 0, padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8))), child: Text('Apply', style: GoogleFonts.inter(fontWeight: FontWeight.w600))),
                            ],
                          ),
                          const SizedBox(height: 24),
                          
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Subtotal', style: GoogleFonts.inter(color: EpicureanTheme.secondary)), Text('₹${AppData.cartTotal.toStringAsFixed(0)}', style: GoogleFonts.inter(color: EpicureanTheme.secondary))]),
                          const SizedBox(height: 12),
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Delivery Fee', style: GoogleFonts.inter(color: EpicureanTheme.secondary)), Text('₹85', style: GoogleFonts.inter(color: EpicureanTheme.secondary))]),
                          if (_selectedTime == 'Priority') ...[
                            const SizedBox(height: 12),
                            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Priority Delivery', style: GoogleFonts.inter(color: EpicureanTheme.secondary)), Text('₹149', style: GoogleFonts.inter(color: EpicureanTheme.secondary))]),
                          ],
                          const SizedBox(height: 12),
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Taxes & Fees', style: GoogleFonts.inter(color: EpicureanTheme.secondary)), Text('₹45', style: GoogleFonts.inter(color: EpicureanTheme.secondary))]),
                          const SizedBox(height: 16),
                          const Divider(),
                          const SizedBox(height: 16),
                          
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('Total', style: GoogleFonts.plusJakartaSans(fontSize: 20, fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)), Text('₹${(AppData.cartTotal + (AppData.cartTotal > 0 ? 85 + 45 + (_selectedTime == 'Priority' ? 149 : 0) : 0)).toStringAsFixed(0)}', style: GoogleFonts.plusJakartaSans(fontSize: 24, fontWeight: FontWeight.w700, color: EpicureanTheme.onSurface))]),
                          const SizedBox(height: 32),
                          
                          SizedBox(
                            width: double.infinity,
                            child: ElevatedButton.icon(
                              onPressed: AppData.cart.isEmpty ? null : () {
                                ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: const Text('Order Placed Successfully!'), backgroundColor: EpicureanTheme.primary));
                                setState((){ AppData.cart.clear(); });
                                Navigator.pop(context);
                              },
                              icon: const Text('Place Order'),
                              label: const Icon(Icons.arrow_forward, size: 20),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: EpicureanTheme.primary, foregroundColor: Colors.white,
                                padding: const EdgeInsets.symmetric(vertical: 24),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                                textStyle: GoogleFonts.plusJakartaSans(fontSize: 18, fontWeight: FontWeight.w700),
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),
                          Text('By placing your order, you agree to our Terms of Service and Privacy Policy.', textAlign: TextAlign.center, style: GoogleFonts.inter(fontSize: 12, color: EpicureanTheme.secondary)),
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ==========================================
// PRESERVED SCREENS
// ==========================================
class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Your Orders', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)), backgroundColor: EpicureanTheme.surface, elevation: 1, iconTheme: const IconThemeData(color: EpicureanTheme.onSurface)),
      body: Center(child: Text('Orders timeline will appear here.', style: GoogleFonts.inter(fontSize: 16, color: EpicureanTheme.secondary))),
    );
  }
}

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteFoods = AppData.allFoods.where((f) => AppData.favorites.contains(f['name'])).toList();

    return Scaffold(
      appBar: AppBar(title: Text('Saved Favorites', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)), backgroundColor: EpicureanTheme.surface, elevation: 1, iconTheme: const IconThemeData(color: EpicureanTheme.onSurface)),
      body: favoriteFoods.isEmpty
          ? Center(child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [const Icon(Icons.favorite_border, size: 80, color: EpicureanTheme.surfaceContainerHighest), const SizedBox(height: 16), Text('No favorites yet.', style: GoogleFonts.plusJakartaSans(fontSize: 20, color: EpicureanTheme.onSurface))]))
          : GridView.builder(
              padding: const EdgeInsets.all(32),
              itemCount: favoriteFoods.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: MediaQuery.of(context).size.width < 768 ? 1 : 2, crossAxisSpacing: 32, mainAxisSpacing: 32, childAspectRatio: 1.0),
              itemBuilder: (context, index) {
                return EpicureanFoodCard(food: favoriteFoods[index]);
              },
            ),
    );
  }
}

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Settings', style: GoogleFonts.plusJakartaSans(fontWeight: FontWeight.w600, color: EpicureanTheme.onSurface)), backgroundColor: EpicureanTheme.surface, elevation: 1, iconTheme: const IconThemeData(color: EpicureanTheme.onSurface)),
      body: Center(child: Text('Settings panel will appear here.', style: GoogleFonts.inter(fontSize: 16, color: EpicureanTheme.secondary))),
    );
  }
}