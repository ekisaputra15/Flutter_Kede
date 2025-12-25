import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uts_kelompok1/providers/cart_provider.dart';
import 'package:uts_kelompok1/models/cart_model.dart';
import 'package:uts_kelompok1/screens/cart/checkout_screen.dart';
import 'package:uts_kelompok1/widgets/bottom_nav_bar.dart';
import 'package:uts_kelompok1/widgets/custom_image.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  _CartScreenState createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartProvider>().loadCart();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        toolbarHeight: 68,
        leading: const SizedBox.shrink(),
        titleSpacing: 20,
        title: const Text(
          'Shopping Cart',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontSize: 22,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 20),
            child: Consumer<CartProvider>(
              builder: (context, provider, child) {
                if (provider.cart == null || provider.cart!.items.isEmpty) return const SizedBox.shrink();
                return Center(
                  child: TextButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => const CheckoutScreen(),
                        ),
                      );
                    },
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      foregroundColor: const Color(0xFF39B54A),
                      textStyle: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    child: const Text('Checkout'),
                  ),
                );
              },
            ),
          ),
        ],
        bottom: const PreferredSize(
          preferredSize: Size.fromHeight(1),
          child: Divider(height: 1, thickness: 1, color: Color(0xFFE5E7EB)),
        ),
      ),
      body: Consumer<CartProvider>(
        builder: (context, provider, child) {
          final items = provider.cart?.items ?? [];
          
          if (provider.isLoading && items.isEmpty) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.shopping_cart_outlined, size: 80, color: Colors.grey[300]),
                  const SizedBox(height: 16),
                  const Text('Your cart is empty', style: TextStyle(fontSize: 18, color: Colors.grey)),
                ],
              ),
            );
          }

          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(20, 22, 20, 34),
            itemCount: items.length,
            separatorBuilder: (_, __) => const SizedBox(height: 18),
            itemBuilder: (context, index) => _buildCartItem(items[index], provider),
          );
        },
      ),
      bottomNavigationBar: const BottomNavBar(currentIndex: 2),
    );
  }

  Widget _buildCartItem(CartItemModel item, CartProvider provider) {
    const Color accentGreen = Color(0xFF39B54A);
    return Dismissible(
      key: Key(item.id.toString()),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        color: Colors.red,
        child: const Icon(Icons.delete, color: Colors.white),
      ),
      onDismissed: (_) {
        provider.removeItem(item.id);
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildProductPreview(item, accentGreen),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product?.category?.name.toUpperCase() ?? 'PRODUCT',
                  style: const TextStyle(
                    color: Color(0xFF94A3B8),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  item.product?.name ?? 'Unknown Item',
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 15,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 14),
                Row(
                  children: [
                    Text(
                      'Rp ${item.subtotalValue.toStringAsFixed(0)}',
                      style: const TextStyle(
                        color: Color(0xFF28B463),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const Spacer(),
                    _QuantitySelector(
                      quantity: item.quantity,
                      onDecrease: () {
                        if (item.quantity > 1) {
                          provider.updateQuantity(itemId: item.id, quantity: item.quantity - 1);
                        } else {
                          provider.removeItem(item.id);
                        }
                      },
                      onIncrease: () {
                        provider.updateQuantity(itemId: item.id, quantity: item.quantity + 1);
                      },
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProductPreview(CartItemModel item, Color accentColor) {
    return SizedBox(
      width: 86,
      height: 108,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: CustomImage(
                imageUrl: item.product?.primaryImage ?? '',
                width: 86,
                height: 86,
                fit: BoxFit.cover,
              ),
            ),
          ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: Container(
              width: 86,
              height: 34,
              decoration: BoxDecoration(
                color: accentColor,
                borderRadius: BorderRadius.circular(22),
              ),
              alignment: Alignment.center,
              child: Text(
                'Rp ${item.product?.discountPriceValue.toStringAsFixed(0)}',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.1,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuantitySelector extends StatelessWidget {
  final int quantity;
  final VoidCallback onDecrease;
  final VoidCallback onIncrease;

  const _QuantitySelector({
    Key? key,
    required this.quantity,
    required this.onDecrease,
    required this.onIncrease,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    const Color pillColor = Color(0xFFF3F4F6);
    const Color buttonBorder = Color(0xFFE5E7EB);
    const Color iconColor = Color(0xFF2C3E50);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      decoration: BoxDecoration(
        color: pillColor,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildIconButton(
              icon: Icons.remove,
              onTap: onDecrease,
              borderColor: buttonBorder,
              iconColor: iconColor),
          const SizedBox(width: 12),
          Text(
            '$quantity',
            style: const TextStyle(
              color: Color(0xFF1F2937),
              fontSize: 14,
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(width: 12),
          _buildIconButton(
              icon: Icons.add,
              onTap: onIncrease,
              borderColor: buttonBorder,
              iconColor: iconColor),
        ],
      ),
    );
  }

  Widget _buildIconButton({
    required IconData icon,
    required VoidCallback onTap,
    required Color borderColor,
    required Color iconColor,
  }) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: Container(
          width: 28,
          height: 28,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: borderColor),
          ),
          child: Icon(icon, color: iconColor, size: 14),
        ),
      ),
    );
  }
}

