import 'package:flutter/material.dart';
import 'cart_page.dart';
import 'payment_page.dart';
import 'wishlist_page.dart';

class ProductPage extends StatefulWidget {
  final String? name;
  final String? price;
  final String? imageUrl;

  const ProductPage({
    super.key,
    this.name,
    this.price,
    this.imageUrl,
  });

  @override
  State<ProductPage> createState() => _ProductPageState();
}

class _ProductPageState extends State<ProductPage> {
  String _selectedSize = 'M';
  int _selectedColorIndex = 1; // default black
  int _quantity = 1;
  bool _isWishlisted = false;

  final List<String> _sizes = ['S', 'M', 'L', 'XL'];
  final List<Color> _colors = [
    const Color(0xFFF7CECE), // pink
    Colors.black,
    const Color(0xFF90B4E8), // blue
  ];

  void _increaseQty() => setState(() => _quantity++);
  void _decreaseQty() {
    if (_quantity > 1) setState(() => _quantity--);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // ── Hero image area ────────────────────────────────────────────
          Expanded(
            flex: 5,
            child: Stack(
              children: [
                // Full-width product image
                SizedBox(
                  width: double.infinity,
                  height: double.infinity,
                  child: Image.asset(
                    widget.imageUrl ?? 'assets/images/product/download_1.jpg',
                    fit: BoxFit.cover,
                  ),
                ),
                // Back button
                Positioned(
                  top: 48,
                  left: 16,
                  child: GestureDetector(
                    onTap: () => Navigator.pop(context),
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: const Icon(Icons.arrow_back, size: 20),
                    ),
                  ),
                ),
                // Wishlist button
                Positioned(
                  top: 48,
                  right: 16,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        _isWishlisted = !_isWishlisted;
                        if (_isWishlisted) {
                          globalWishlist.add(WishlistItem(
                            name: widget.name ?? 'Long Top Summer Dress',
                            price: widget.price ?? '\$44.99',
                            imageUrl: widget.imageUrl ?? 'assets/images/product/download_1.jpg',
                          ));
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Added to Wishlist!'), duration: Duration(seconds: 1)),
                          );
                          Navigator.push(context, MaterialPageRoute(builder: (_) => const WishlistPage()));
                        }
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.12),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: Icon(
                        _isWishlisted
                            ? Icons.favorite
                            : Icons.favorite_border,
                        color: _isWishlisted
                            ? const Color(0xFFE91E8C)
                            : Colors.grey,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ── Product details panel ──────────────────────────────────────
          Expanded(
            flex: 6,
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Name + Rating
                  Text(
                    widget.name ?? 'Long Top Summer Dress',
                    style: const TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      Text(
                        widget.price ?? '\$44.99',
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(width: 14),
                      const Icon(Icons.star, color: Colors.amber, size: 18),
                      const SizedBox(width: 4),
                      Text(
                        '4.8(120)',
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey[600],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),

                  // Description
                  const Text(
                    'Description',
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w700,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Light and stylish long top perfect for summer days. made with high quality febric',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.grey[600],
                      height: 1.5,
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Size selector
                  const Text(
                    'Size',
                    style: TextStyle(
                        fontSize: 14, fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: _sizes.map((size) {
                      final isSelected = _selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => _selectedSize = size),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 180),
                          margin: const EdgeInsets.only(right: 10),
                          width: 44,
                          height: 44,
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFF7CECE)
                                : const Color(0xFFF2F2F2),
                            shape: BoxShape.circle,
                            border: isSelected
                                ? Border.all(
                                    color: const Color(0xFFE91E8C),
                                    width: 1.5)
                                : null,
                          ),
                          child: Center(
                            child: Text(
                              size,
                              style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isSelected
                                    ? const Color(0xFFE91E8C)
                                    : Colors.black87,
                              ),
                            ),
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 16),

                  // Color + Quantity row
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Color label + swatches
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Color',
                              style: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w700),
                            ),
                            const SizedBox(height: 8),
                            Row(
                              children: List.generate(_colors.length, (i) {
                                final isSelected = _selectedColorIndex == i;
                                return GestureDetector(
                                  onTap: () =>
                                      setState(() => _selectedColorIndex = i),
                                  child: AnimatedContainer(
                                    duration:
                                        const Duration(milliseconds: 180),
                                    margin: const EdgeInsets.only(right: 10),
                                    width: 28,
                                    height: 28,
                                    decoration: BoxDecoration(
                                      color: _colors[i],
                                      shape: BoxShape.circle,
                                      border: isSelected
                                          ? Border.all(
                                              color: const Color(0xFFE91E8C),
                                              width: 2)
                                          : Border.all(
                                              color: Colors.grey.shade300,
                                              width: 1),
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ],
                        ),
                      ),

                      // Quantity controls
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          const SizedBox(height: 22),
                          Container(
                            decoration: BoxDecoration(
                              color: const Color(0xFFF5F5F5),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              children: [
                                GestureDetector(
                                  onTap: _decreaseQty,
                                  child: Container(
                                    width: 34,
                                    height: 34,
                                    alignment: Alignment.center,
                                    child: const Text(
                                      '-',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(
                                  width: 28,
                                  child: Center(
                                    child: Text(
                                      '$_quantity',
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                  ),
                                ),
                                GestureDetector(
                                  onTap: _increaseQty,
                                  child: Container(
                                    width: 34,
                                    height: 34,
                                    alignment: Alignment.center,
                                    child: const Text(
                                      '+',
                                      style: TextStyle(
                                        fontSize: 20,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            'Quantity',
                            style: TextStyle(
                                fontSize: 12, color: Colors.grey),
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 22),

                  // Action Buttons
                  Row(
                    children: [
                      Expanded(
                        child: SizedBox(
                          height: 54,
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Color(0xFFF7CECE), width: 2),
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                              foregroundColor: Colors.black87,
                            ),
                            onPressed: () {
                              // Create a new cart item from current selection
                              final newItem = CartItem(
                                name: widget.name ?? 'Long Top Summer Dress',
                                size: _selectedSize,
                                color: _selectedColorIndex == 0 ? 'Pink' : (_selectedColorIndex == 1 ? 'Black' : 'Blue'),
                                price: double.tryParse((widget.price ?? '44.99').replaceAll('Rs. ', '').replaceAll('\$', '').replaceAll(',', '')) ?? 44.99,
                                imagePath: widget.imageUrl ?? 'assets/images/product/download_1.jpg',
                                quantity: _quantity,
                              );
                              
                              // Add to the global cart
                              globalCart.add(newItem);

                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  content: Text('${newItem.name} added to Cart!'),
                                  duration: const Duration(seconds: 1),
                                  backgroundColor: const Color(0xFF2D2E32),
                                ),
                              );
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage()));
                            },
                            child: const Text('Add to Cart', style: TextStyle(fontWeight: FontWeight.w900)),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: SizedBox(
                          height: 54,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF2D2E32),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                            ),
                            onPressed: () {
                              Navigator.push(context, MaterialPageRoute(builder: (_) => const PaymentPage()));
                            },
                            child: const Text('Buy Now', style: TextStyle(fontWeight: FontWeight.w900)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
