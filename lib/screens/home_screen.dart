import 'package:flutter/material.dart';
import '../data/spectacles_data.dart';
import '../models/spectacle.dart';
import '../widgets/spectacle_card.dart';
import 'cart_screen.dart';
import 'spectacle_detail_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  SpectacleCategory _selectedCategory = SpectacleCategory.all;
  String _searchQuery = '';
  final Set<String> _wishlistIds = {};
  final List<CartItem> _cartItems = [];

  int get _cartCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  List<Spectacle> get _filteredSpectacles {
    return spectaclesCatalog.where((spec) {
      final matchesCategory =
          _selectedCategory == SpectacleCategory.all ||
          spec.category == _selectedCategory;
      final q = _searchQuery.trim().toLowerCase();
      final matchesSearch =
          q.isEmpty ||
          spec.name.toLowerCase().contains(q) ||
          spec.brand.toLowerCase().contains(q) ||
          spec.frameShape.label.toLowerCase().contains(q);
      return matchesCategory && matchesSearch;
    }).toList();
  }

  void _toggleWishlist(String id) {
    setState(() {
      if (_wishlistIds.contains(id)) {
        _wishlistIds.remove(id);
      } else {
        _wishlistIds.add(id);
      }
    });
  }

  void _addToCart(
    Spectacle spectacle,
    FrameColorOption colorOption,
    LensPackage lensPackage,
  ) {
    setState(() {
      final existingIndex = _cartItems.indexWhere(
        (item) =>
            item.spectacle.id == spectacle.id &&
            item.colorOption.name == colorOption.name &&
            item.lensPackage.id == lensPackage.id,
      );
      if (existingIndex >= 0) {
        _cartItems[existingIndex].quantity++;
      } else {
        _cartItems.add(
          CartItem(
            spectacle: spectacle,
            colorOption: colorOption,
            lensPackage: lensPackage,
          ),
        );
      }
    });
  }

  void _updateCartQuantity(int index, int delta) {
    setState(() {
      final nextQty = _cartItems[index].quantity + delta;
      if (nextQty <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index].quantity = nextQty;
      }
    });
  }

  void _removeCartItem(int index) {
    setState(() {
      _cartItems.removeAt(index);
    });
  }

  void _clearCart() {
    setState(() {
      _cartItems.clear();
    });
  }

  void _openCart() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => CartScreen(
          cartItems: _cartItems,
          onUpdateQuantity: _updateCartQuantity,
          onRemoveItem: _removeCartItem,
          onClearCart: _clearCart,
        ),
      ),
    );
  }

  void _openDetail(Spectacle spectacle) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => SpectacleDetailScreen(
          spectacle: spectacle,
          isWishlisted: _wishlistIds.contains(spectacle.id),
          onToggleWishlist: () => _toggleWishlist(spectacle.id),
          onAddToCart: _addToCart,
          onOpenCart: _openCart,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final specs = _filteredSpectacles;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        titleSpacing: 16,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: const Color(0xFF00BAC6),
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Icon(
                Icons.remove_red_eye_outlined,
                color: Colors.white,
                size: 20,
              ),
            ),
            const SizedBox(width: 10),
            const Text(
              'lenskart',
              style: TextStyle(
                color: Color(0xFF000042),
                fontWeight: FontWeight.w900,
                fontSize: 22,
                letterSpacing: -0.5,
              ),
            ),
          ],
        ),
        actions: [
          Stack(
            alignment: Alignment.center,
            children: [
              IconButton(
                tooltip: 'Shopping Cart',
                onPressed: _openCart,
                icon: const Icon(
                  Icons.shopping_bag_outlined,
                  color: Color(0xFF000042),
                ),
              ),
              if (_cartCount > 0)
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(4),
                    decoration: const BoxDecoration(
                      color: Color(0xFF00BAC6),
                      shape: BoxShape.circle,
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 18,
                      minHeight: 18,
                    ),
                    child: Text(
                      '$_cartCount',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 6),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // Search bar + Promo banner + Category chips
          SliverToBoxAdapter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: Colors.white,
                  padding: const EdgeInsets.fromLTRB(16, 4, 16, 14),
                  child: TextField(
                    onChanged: (value) => setState(() => _searchQuery = value),
                    decoration: InputDecoration(
                      hintText: 'Search frames, brands, shapes...',
                      prefixIcon: const Icon(
                        Icons.search,
                        color: Color(0xFF000042),
                      ),
                      filled: true,
                      fillColor: const Color(0xFFF3F6FA),
                      contentPadding: const EdgeInsets.symmetric(vertical: 0),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(14),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),

                // Promo Banner
                Container(
                  margin: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [Color(0xFF000042), Color(0xFF005B7F)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF00BAC6),
                                borderRadius: BorderRadius.circular(6),
                              ),
                              child: const Text(
                                'GOLD OFFER',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Buy 1 Get 1 Free on Eyeglasses',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 17,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              'Tap any frame to view specs & lens options',
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                      const Icon(
                        Icons.auto_awesome,
                        color: Color(0xFF64FFDA),
                        size: 36,
                      ),
                    ],
                  ),
                ),

                // Category filter chips
                SizedBox(
                  height: 44,
                  child: ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    scrollDirection: Axis.horizontal,
                    itemCount: SpectacleCategory.values.length,
                    separatorBuilder: (_, _) => const SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final category = SpectacleCategory.values[index];
                      final isSelected = category == _selectedCategory;
                      return ChoiceChip(
                        label: Text(category.label),
                        selected: isSelected,
                        onSelected: (_) =>
                            setState(() => _selectedCategory = category),
                        selectedColor: const Color(0xFF000042),
                        backgroundColor: Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : const Color(0xFF000042),
                          fontWeight: FontWeight.w600,
                        ),
                        side: BorderSide(
                          color: isSelected
                              ? const Color(0xFF000042)
                              : Colors.grey.shade300,
                        ),
                      );
                    },
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),

          // Spectacles grid
          if (specs.isEmpty)
            const SliverFillRemaining(
              hasScrollBody: false,
              child: Center(
                child: Text(
                  'No spectacles match your search.',
                  style: TextStyle(
                    fontSize: 15,
                    color: Colors.grey,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            )
          else
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
              sliver: SliverGrid(
                gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
                  maxCrossAxisExtent: 260,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 0.72,
                ),
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    final spec = specs[index];
                    return SpectacleCard(
                      spectacle: spec,
                      isWishlisted: _wishlistIds.contains(spec.id),
                      onToggleWishlist: () => _toggleWishlist(spec.id),
                      onTap: () => _openDetail(spec),
                    );
                  },
                  childCount: specs.length,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
