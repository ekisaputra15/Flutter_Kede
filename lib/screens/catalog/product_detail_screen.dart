import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uts_kelompok1/providers/product_provider.dart';
import 'package:uts_kelompok1/providers/cart_provider.dart';
import 'package:uts_kelompok1/models/product_model.dart';
import 'package:uts_kelompok1/models/review_model.dart';
import 'package:uts_kelompok1/widgets/custom_image.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({
    Key? key,
    required this.productId,
  }) : super(key: key);

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int _quantity = 1;
  int _selectedTab = 0; // 0: Description, 1: Review
  late final PageController _pageController;
  int _currentPage = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    
    // Fetch product details
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProductProvider>().loadProductDetail(widget.productId);
    });
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _addToCart(ProductModel product) async {
    final cartProvider = context.read<CartProvider>();
    final success = await cartProvider.addToCart(productId: product.id, quantity: _quantity);
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(success ? 'Added to cart!' : (cartProvider.error ?? 'Failed to add to cart')),
          backgroundColor: success ? const Color(0xFF6BBE3D) : Colors.red,
          action: success ? SnackBarAction(
            label: 'VIEW CART',
            textColor: Colors.white,
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ) : null,
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<ProductProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading && provider.selectedProduct == null) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }

        final product = provider.selectedProduct;
        if (product == null) {
          return Scaffold(
            appBar: AppBar(),
            body: Center(child: Text(provider.error ?? 'Product not found')),
          );
        }

        final List<String> galleryImages = [
          product.primaryImage,
          ...product.images.map((img) => img),
        ].toSet().toList(); // Remove duplicates if any

        final totalDisplayPrice = (product.discountPriceValue * _quantity).toStringAsFixed(0);

        return Scaffold(
          backgroundColor: Colors.white,
          body: Stack(
            children: [
              SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Column(
                  children: [
                    // Image Gallery Section
                    SizedBox(
                      height: MediaQuery.of(context).size.height * 0.45,
                      child: Stack(
                        children: [
                          PageView.builder(
                            controller: _pageController,
                            physics: const BouncingScrollPhysics(),
                            itemCount: galleryImages.length,
                            onPageChanged: (index) {
                              setState(() {
                                _currentPage = index;
                              });
                            },
                            itemBuilder: (context, index) {
                              return CustomImage(
                                imageUrl: galleryImages[index],
                                fit: BoxFit.cover,
                              );
                            },
                          ),
                          // Top Buttons
                          SafeArea(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  _buildCircleButton(
                                    icon: Icons.arrow_back,
                                    onTap: () => Navigator.pop(context),
                                  ),
                                  _buildCircleButton(
                                    icon: Icons.share_outlined,
                                    onTap: () {},
                                  ),
                                ],
                              ),
                            ),
                          ),
                          // Page Indicator
                          if (galleryImages.length > 1)
                            Positioned(
                              bottom: 28,
                              left: 0,
                              right: 0,
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: List.generate(galleryImages.length, (index) {
                                  final isActive = index == _currentPage;
                                  return AnimatedContainer(
                                    duration: const Duration(milliseconds: 250),
                                    margin: const EdgeInsets.symmetric(horizontal: 4),
                                    width: isActive ? 32 : 20,
                                    height: 4,
                                    decoration: BoxDecoration(
                                      color: Colors.white.withOpacity(isActive ? 1 : 0.4),
                                      borderRadius: BorderRadius.circular(2),
                                    ),
                                  );
                                }),
                              ),
                            ),
                        ],
                      ),
                    ),
                    // Product Details Card
                    Transform.translate(
                      offset: const Offset(0, -24),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(32),
                            topRight: Radius.circular(32),
                          ),
                          boxShadow: [
                            BoxShadow(
                              color: Color.fromRGBO(0, 0, 0, 0.08),
                              blurRadius: 20,
                              offset: Offset(0, -8),
                            ),
                          ],
                        ),
                        child: Padding(
                          padding: const EdgeInsets.fromLTRB(24, 32, 24, 160),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                product.category?.name.toUpperCase() ?? 'PRODUCT',
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: Color(0xFF757575),
                                  letterSpacing: 1,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                product.name,
                                style: const TextStyle(
                                  fontSize: 28,
                                  fontWeight: FontWeight.w700,
                                  color: Color(0xFF2C3E50),
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'Rp ${product.discountPriceValue.toStringAsFixed(0)}',
                                        style: const TextStyle(
                                          fontSize: 32,
                                          fontWeight: FontWeight.w700,
                                          color: Color(0xFF6BBE3D),
                                        ),
                                      ),
                                      if (product.hasDiscount)
                                        Text(
                                          'Rp ${product.priceValue.toStringAsFixed(0)}',
                                          style: const TextStyle(
                                            fontSize: 16,
                                            decoration: TextDecoration.lineThrough,
                                            color: Colors.grey,
                                          ),
                                        ),
                                    ],
                                  ),
                                  Container(
                                    decoration: BoxDecoration(
                                      color: const Color(0xFFF5F5F5),
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                    child: Row(
                                      children: [
                                        IconButton(
                                          icon: const Icon(Icons.remove, color: Color(0xFF2C3E50)),
                                          onPressed: () {
                                            if (_quantity > 1) {
                                              setState(() => _quantity--);
                                            }
                                          },
                                        ),
                                        Text(
                                          '$_quantity',
                                          style: const TextStyle(
                                            fontSize: 18,
                                            fontWeight: FontWeight.w600,
                                            color: Color(0xFF2C3E50),
                                          ),
                                        ),
                                        IconButton(
                                          icon: const Icon(Icons.add, color: Color(0xFF2C3E50)),
                                          onPressed: () {
                                            if (_quantity < (product.stock ?? 100)) {
                                              setState(() => _quantity++);
                                            }
                                          },
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  const Icon(Icons.star, color: Color(0xFFFFA726), size: 24),
                                  const SizedBox(width: 4),
                                  Text(
                                    product.ratingValue.toStringAsFixed(1),
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w600,
                                      color: Color(0xFF2C3E50),
                                    ),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '(${product.reviewCount ?? 0} reviews)',
                                    style: const TextStyle(
                                      fontSize: 14,
                                      color: Color(0xFF9E9E9E),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 24),
                              Row(
                                children: [
                                  _buildTab('Description', 0),
                                  const SizedBox(width: 24),
                                  _buildTab('Review', 1),
                                ],
                              ),
                              const SizedBox(height: 16),
                              _buildTabContent(product),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              // Bottom Buttons
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, -5),
                      ),
                    ],
                  ),
                  child: SafeArea(
                    top: false,
                    child: Row(
                      children: [
                        // Favorite Button Placeholder
                        Container(
                          width: 64,
                          height: 64,
                          decoration: BoxDecoration(
                            color: const Color(0xFFFF1744),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: IconButton(
                            icon: const Icon(Icons.favorite_border, color: Colors.white, size: 28),
                            onPressed: () {},
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Add to Cart Button
                        Expanded(
                          child: Consumer<CartProvider>(
                            builder: (context, cart, child) {
                              return Container(
                                height: 64,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF6BBE3D),
                                  borderRadius: BorderRadius.circular(16),
                                  boxShadow: [
                                    BoxShadow(
                                      color: const Color(0xFF6BBE3D).withOpacity(0.3),
                                      blurRadius: 8,
                                      offset: const Offset(0, 4),
                                    ),
                                  ],
                                ),
                                child: Material(
                                  color: Colors.transparent,
                                  child: InkWell(
                                    onTap: cart.isLoading ? null : () => _addToCart(product),
                                    borderRadius: BorderRadius.circular(16),
                                    child: Center(
                                      child: cart.isLoading
                                          ? const CircularProgressIndicator(color: Colors.white)
                                          : Column(
                                              mainAxisAlignment: MainAxisAlignment.center,
                                              children: [
                                                const Text(
                                                  'ADD TO CART',
                                                  style: TextStyle(
                                                    fontSize: 16,
                                                    fontWeight: FontWeight.w700,
                                                    color: Colors.white,
                                                    letterSpacing: 0.5,
                                                  ),
                                                ),
                                                const SizedBox(height: 2),
                                                Text(
                                                  'Rp $totalDisplayPrice',
                                                  style: const TextStyle(
                                                    fontSize: 14,
                                                    fontWeight: FontWeight.w600,
                                                    color: Colors.white,
                                                  ),
                                                ),
                                              ],
                                            ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildTabContent(ProductModel product) {
    if (_selectedTab == 0) {
      return Text(
        product.description ?? 'No description available for this product.',
        style: const TextStyle(
          fontSize: 14,
          color: Color(0xFF757575),
          height: 1.6,
        ),
      );
    } else {
      return const Center(child: Padding(
        padding: EdgeInsets.all(16.0),
        child: Text('Reviews coming soon.'),
      ));
    }
  }

  Widget _buildCircleButton({required IconData icon, required VoidCallback onTap}) {
    return Container(
      decoration: const BoxDecoration(color: Colors.white, shape: BoxShape.circle),
      child: IconButton(icon: Icon(icon), onPressed: onTap),
    );
  }

  Widget _buildTab(String title, int index) {
    final isSelected = _selectedTab == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedTab = index),
      child: Column(
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: 16,
              fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
              color: isSelected ? const Color(0xFF2C3E50) : const Color(0xFF9E9E9E),
            ),
          ),
          if (isSelected)
            Container(
              margin: const EdgeInsets.only(top: 4),
              height: 2,
              width: 20,
              color: const Color(0xFF6BBE3D),
            ),
        ],
      ),
    );
  }
}

