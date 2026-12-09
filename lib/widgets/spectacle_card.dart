import 'package:flutter/material.dart';
import '../models/spectacle.dart';
import 'spectacle_illustration.dart';

class SpectacleCard extends StatelessWidget {
  const SpectacleCard({
    super.key,
    required this.spectacle,
    required this.isWishlisted,
    required this.onToggleWishlist,
    required this.onTap,
  });

  final Spectacle spectacle;
  final bool isWishlisted;
  final VoidCallback onToggleWishlist;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final primaryColor = spectacle.colorOptions.first;
    final theme = Theme.of(context);

    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.grey.shade200),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Top row: Bestseller badge + Wishlist heart
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  if (spectacle.isBestseller)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE0F7F4),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'BESTSELLER',
                        style: TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF00796B),
                          letterSpacing: 0.4,
                        ),
                      ),
                    )
                  else
                    const SizedBox.shrink(),
                  InkWell(
                    onTap: onToggleWishlist,
                    borderRadius: BorderRadius.circular(20),
                    child: Padding(
                      padding: const EdgeInsets.all(4),
                      child: Icon(
                        isWishlisted ? Icons.favorite : Icons.favorite_border,
                        size: 20,
                        color: isWishlisted ? Colors.redAccent : Colors.grey.shade500,
                      ),
                    ),
                  ),
                ],
              ),

              // Spectacle illustration preview
              Expanded(
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF6F8FB),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Center(
                    child: Hero(
                      tag: 'spec-${spectacle.id}',
                      child: SpectacleIllustration(
                        shape: spectacle.frameShape,
                        frameColor: primaryColor.frameColor,
                        lensTint: primaryColor.lensTint,
                        width: 132,
                        height: 68,
                      ),
                    ),
                  ),
                ),
              ),

              // Color dots + Rating
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: spectacle.colorOptions
                        .take(3)
                        .map(
                          (c) => Container(
                            width: 11,
                            height: 11,
                            margin: const EdgeInsets.only(right: 4),
                            decoration: BoxDecoration(
                              color: c.frameColor,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.black12),
                            ),
                          ),
                        )
                        .toList(),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F8E9),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Row(
                      children: [
                        Text(
                          spectacle.rating.toStringAsFixed(1),
                          style: const TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF2E7D32),
                          ),
                        ),
                        const SizedBox(width: 2),
                        const Icon(Icons.star, size: 11, color: Color(0xFF2E7D32)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),

              // Brand & Name
              Text(
                spectacle.brand,
                style: theme.textTheme.labelSmall?.copyWith(
                  color: Colors.grey.shade600,
                  fontWeight: FontWeight.w600,
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                spectacle.name,
                style: theme.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF000042),
                ),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 4),

              // Price & Discount
              FittedBox(
                fit: BoxFit.scaleDown,
                alignment: Alignment.centerLeft,
                child: Row(
                  children: [
                    Text(
                      '₹${spectacle.price}',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF000042),
                      ),
                    ),
                    const SizedBox(width: 6),
                    Text(
                      '₹${spectacle.originalPrice}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade500,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Text(
                      '${spectacle.discountPercent}% off',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF00A99D),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
