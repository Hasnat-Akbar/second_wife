import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../providers/app_providers.dart';
import '../../../widgets/glass_container.dart';
import '../../../core/constants/app_colors.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Padding(
      padding: const EdgeInsets.only(top: 120, bottom: 80, left: 24, right: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: cart.items.isEmpty
              ? _buildEmptyCart(context)
              : _buildPopulatedCart(context, cart, isDesktop),
        ),
      ),
    );
  }

  Widget _buildEmptyCart(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const SizedBox(height: 60),
        Container(
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.surfaceContainerHighest.withOpacity(0.5)),
          child: const Icon(Icons.shopping_cart_outlined,
              size: 80, color: AppColors.outlineVariant),
        ),
        const SizedBox(height: 32),
        Text('Your Cart is Empty',
            style: Theme.of(context).textTheme.headlineLarge),
        const SizedBox(height: 16),
        Text('Looks like you haven\'t made your choice yet.',
            style: Theme.of(context)
                .textTheme
                .bodyLarge
                ?.copyWith(color: AppColors.onSurfaceVariant)),
        const SizedBox(height: 40),
        ElevatedButton(
            onPressed: () => context.go('/menu'),
            child: const Text('Explore Menu')),
        const SizedBox(height: 60),
      ],
    );
  }

  Widget _buildPopulatedCart(
      BuildContext context, CartProvider cart, bool isDesktop) {
    return Flex(
      direction: isDesktop ? Axis.horizontal : Axis.vertical,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Cart Items List
        Expanded(
          flex: isDesktop ? 2 : 0,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Your Cart',
                      style: Theme.of(context).textTheme.displaySmall),
                  TextButton.icon(
                    onPressed: () => cart.clearCart(),
                    icon: const Icon(Icons.delete_outline,
                        color: AppColors.error),
                    label: const Text('Clear All',
                        style: TextStyle(color: AppColors.error)),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cart.items.length,
                separatorBuilder: (_, __) => const SizedBox(height: 16),
                itemBuilder: (context, index) {
                  final item = cart.items[index];
                  return GlassContainer(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: CachedNetworkImage(
                            imageUrl: item.product.imageUrl,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(item.product.name,
                                  style:
                                      Theme.of(context).textTheme.titleLarge),
                              const SizedBox(height: 4),
                              Text(item.product.category,
                                  style: Theme.of(context)
                                      .textTheme
                                      .labelSmall
                                      ?.copyWith(
                                          color: AppColors.onSurfaceVariant)),
                              const SizedBox(height: 8),
                              Text('\$${item.product.price.toStringAsFixed(2)}',
                                  style: Theme.of(context)
                                      .textTheme
                                      .titleLarge
                                      ?.copyWith(color: AppColors.primary)),
                            ],
                          ),
                        ),
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(color: AppColors.outlineVariant),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, size: 16),
                                onPressed: () =>
                                    cart.updateQuantity(item.product.id, -1),
                                color: AppColors.onSurfaceVariant,
                              ),
                              Text(item.quantity.toString(),
                                  style:
                                      Theme.of(context).textTheme.titleLarge),
                              IconButton(
                                icon: const Icon(Icons.add, size: 16),
                                onPressed: () =>
                                    cart.updateQuantity(item.product.id, 1),
                                color: AppColors.onSurfaceVariant,
                              ),
                            ],
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ],
          ),
        ),
        if (isDesktop)
          const SizedBox(width: 40)
        else
          const SizedBox(height: 40),

        // Order Summary Column
        Expanded(
          flex: isDesktop ? 1 : 0,
          child: GlassContainer(
            padding: const EdgeInsets.all(32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Order Summary',
                    style: Theme.of(context).textTheme.headlineLarge),
                const SizedBox(height: 24),
                _buildSummaryRow(context, 'Subtotal', cart.subtotal),
                const SizedBox(height: 16),
                _buildSummaryRow(context, 'Delivery Fee', cart.deliveryFee),
                const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Divider(color: AppColors.outlineVariant),
                ),
                _buildSummaryRow(context, 'Grand Total', cart.grandTotal,
                    isTotal: true),
                const SizedBox(height: 32),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 20)),
                    onPressed: () => context.push('/checkout'),
                    child: const Text('Proceed to Checkout'),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }

  Widget _buildSummaryRow(BuildContext context, String label, double amount,
      {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: isTotal
                ? Theme.of(context).textTheme.titleLarge
                : Theme.of(context).textTheme.bodyLarge),
        Text(
          '\$${amount.toStringAsFixed(2)}',
          style: (isTotal
                  ? Theme.of(context).textTheme.titleLarge
                  : Theme.of(context).textTheme.bodyLarge)
              ?.copyWith(
            color: isTotal ? AppColors.primary : AppColors.onSurface,
          ),
        ),
      ],
    );
  }
}
