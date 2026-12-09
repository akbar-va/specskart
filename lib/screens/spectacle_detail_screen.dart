import 'package:flutter/material.dart';
import '../data/spectacles_data.dart';
import '../models/spectacle.dart';
import '../widgets/spectacle_illustration.dart';

class SpectacleDetailScreen extends StatefulWidget {
  const SpectacleDetailScreen({
    super.key,
    required this.spectacle,
    required this.isWishlisted,
    required this.onToggleWishlist,
    required this.onAddToCart,
    required this.onOpenCart,
  });

  final Spectacle spectacle;
  final bool isWishlisted;
  final VoidCallback onToggleWishlist;
  final void Function(
    Spectacle spectacle,
    FrameColorOption colorOption,
    LensPackage lensPackage,
  ) onAddToCart;
  final VoidCallback onOpenCart;

  @override
  State<SpectacleDetailScreen> createState() => _SpectacleDetailScreenState();
}

class _SpectacleDetailScreenState extends State<SpectacleDetailScreen> {
  int _selectedColorIndex = 0;
  int _selectedLensIndex = 1; // Default to Zero Power Blue-Cut
  late bool _wishlisted;

  @override
  void initState() {
    super.initState();
    _wishlisted = widget.isWishlisted;
  }

  @override
  Widget build(BuildContext context) {
    final spec = widget.spectacle;
    final selectedColor = spec.colorOptions[_selectedColorIndex];
    final selectedLens = defaultLensPackages[_selectedLensIndex];
    final finalPrice = spec.price + selectedLens.extraPrice;

    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FC),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF000042),
        elevation: 0,
        title: Text(
          spec.brand,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 18),
        ),
        actions: [
          IconButton(
            tooltip: _wishlisted ? 'Remove from Wishlist' : 'Add to Wishlist',
            onPressed: () {
              setState(() => _wishlisted = !_wishlisted);
              widget.onToggleWishlist();
            },
            icon: Icon(
              _wishlisted ? Icons.favorite : Icons.favorite_border,
              color: _wishlisted ? Colors.redAccent : const Color(0xFF000042),
            ),
          ),
          IconButton(
            tooltip: 'View Cart',
            onPressed: widget.onOpenCart,
            icon: const Icon(Icons.shopping_bag_outlined),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Hero spectacle image showcase
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.fromLTRB(24, 20, 24, 24),
              child: Column(
                children: [
                  Container(
                    height: 190,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: const Color(0xFFF4F7FB),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Stack(
                      children: [
                        Center(
                          child: Hero(
                            tag: 'spec-${spec.id}',
                            child: SpectacleIllustration(
                              shape: spec.frameShape,
                              frameColor: selectedColor.frameColor,
                              lensTint: selectedColor.lensTint,
                              width: 240,
                              height: 124,
                            ),
                          ),
                        ),
                        Positioned(
                          top: 12,
                          left: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(20),
                              border: Border.all(color: Colors.grey.shade200),
                            ),
                            child: Text(
                              spec.frameShape.label,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF000042),
                              ),
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF000042),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Text(
                              selectedColor.name,
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Frame color swatches
                  Row(
                    children: [
                      const Text(
                        'Frame Color:',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          color: Color(0xFF000042),
                        ),
                      ),
                      const SizedBox(width: 12),
                      ...List.generate(spec.colorOptions.length, (index) {
                        final option = spec.colorOptions[index];
                        final isSelected = index == _selectedColorIndex;
                        return GestureDetector(
                          onTap: () =>
                              setState(() => _selectedColorIndex = index),
                          child: Container(
                            margin: const EdgeInsets.only(right: 10),
                            padding: const EdgeInsets.all(3),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: isSelected
                                    ? const Color(0xFF00BAC6)
                                    : Colors.grey.shade300,
                                width: isSelected ? 2.5 : 1,
                              ),
                            ),
                            child: CircleAvatar(
                              radius: 12,
                              backgroundColor: option.frameColor,
                            ),
                          ),
                        );
                      }),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Title, rating, and pricing
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          spec.name,
                          style: const TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF000042),
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF1F8E9),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          children: [
                            Text(
                              '${spec.rating}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF2E7D32),
                              ),
                            ),
                            const SizedBox(width: 3),
                            const Icon(
                              Icons.star,
                              size: 15,
                              color: Color(0xFF2E7D32),
                            ),
                            Text(
                              ' (${spec.reviewCount})',
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.grey.shade700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      Text(
                        '₹$finalPrice',
                        style: const TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.w900,
                          color: Color(0xFF000042),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        '₹${spec.originalPrice + selectedLens.extraPrice}',
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.grey.shade500,
                          decoration: TextDecoration.lineThrough,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 2,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xFFE0F7F4),
                          borderRadius: BorderRadius.circular(6),
                        ),
                        child: Text(
                          '${spec.discountPercent}% OFF',
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF00897B),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Inclusive of all taxes • Free 14-day returns',
                    style: TextStyle(fontSize: 12, color: Colors.grey.shade600),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Lens package selector
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Select Lens Package',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF000042),
                    ),
                  ),
                  const SizedBox(height: 12),
                  ...List.generate(defaultLensPackages.length, (index) {
                    final pkg = defaultLensPackages[index];
                    final isSelected = index == _selectedLensIndex;
                    return InkWell(
                      onTap: () => setState(() => _selectedLensIndex = index),
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        margin: const EdgeInsets.only(bottom: 10),
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: isSelected
                              ? const Color(0xFFE8F9FA)
                              : Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xFF00BAC6)
                                : Colors.grey.shade300,
                            width: isSelected ? 1.8 : 1,
                          ),
                        ),
                        child: Row(
                          children: [
                            Icon(
                              isSelected
                                  ? Icons.radio_button_checked
                                  : Icons.radio_button_off,
                              color: isSelected
                                  ? const Color(0xFF00BAC6)
                                  : Colors.grey.shade500,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    pkg.title,
                                    style: const TextStyle(
                                      fontWeight: FontWeight.w700,
                                      color: Color(0xFF000042),
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    pkg.subtitle,
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey.shade600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              pkg.extraPrice == 0
                                  ? 'Included'
                                  : '+₹${pkg.extraPrice}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF000042),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }),
                ],
              ),
            ),

            const SizedBox(height: 10),

            // Frame specifications & description
            Container(
              width: double.infinity,
              color: Colors.white,
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Spectacle Details',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF000042),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    spec.description,
                    style: TextStyle(
                      fontSize: 14,
                      height: 1.5,
                      color: Colors.grey.shade700,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: spec.features
                        .map(
                          (f) => Chip(
                            label: Text(
                              f,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF000042),
                              ),
                            ),
                            backgroundColor: const Color(0xFFF0F4F8),
                            side: BorderSide.none,
                          ),
                        )
                        .toList(),
                  ),
                  const SizedBox(height: 16),
                  _SpecRow(label: 'Frame Shape', value: spec.frameShape.label),
                  _SpecRow(label: 'Frame Width', value: spec.frameWidth),
                  _SpecRow(label: 'Material', value: spec.material),
                  _SpecRow(label: 'Weight', value: spec.weight),
                ],
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.06),
                blurRadius: 10,
                offset: const Offset(0, -3),
              ),
            ],
          ),
          child: Row(
            children: [
              Expanded(
                child: OutlinedButton.icon(
                  onPressed: () {
                    widget.onAddToCart(spec, selectedColor, selectedLens);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${spec.name} added to cart'),
                        action: SnackBarAction(
                          label: 'VIEW CART',
                          onPressed: widget.onOpenCart,
                        ),
                      ),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                    foregroundColor: const Color(0xFF000042),
                    side: const BorderSide(color: Color(0xFF000042), width: 1.5),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  icon: const Icon(Icons.add_shopping_cart),
                  label: const Text(
                    'Add to Cart',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton(
                  onPressed: () {
                    widget.onAddToCart(spec, selectedColor, selectedLens);
                    widget.onOpenCart();
                  },
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFF00BAC6),
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: Text(
                    'Buy Now • ₹$finalPrice',
                    style: const TextStyle(fontWeight: FontWeight.w800),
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

class _SpecRow extends StatelessWidget {
  const _SpecRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
          ),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              color: Color(0xFF000042),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
