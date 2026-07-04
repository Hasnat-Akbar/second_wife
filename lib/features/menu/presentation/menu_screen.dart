import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/app_providers.dart';
import '../../../widgets/product_card.dart';
import '../../../core/constants/app_colors.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  String _selectedCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final menuProvider = context.watch<MenuProvider>();
    final products = _selectedCategory == 'All'
        ? menuProvider.products
        : menuProvider.products
            .where((p) => p.category == _selectedCategory)
            .toList();

    return Column(
      children: [
        // Page Header
        Container(
          width: double.infinity,
          padding:
              const EdgeInsets.only(top: 120, bottom: 40, left: 24, right: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [AppColors.surfaceContainerLowest, AppColors.background],
            ),
          ),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Our Menu',
                      style: Theme.of(context)
                          .textTheme
                          .displayLarge
                          ?.copyWith(color: AppColors.primary)),
                  const SizedBox(height: 8),
                  Text('Curated highlights from the grill and the pan.',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
          ),
        ),

        // Category Filters
        SizedBox(
          height: 60,
          child: ListView.separated(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            scrollDirection: Axis.horizontal,
            itemCount: menuProvider.categories.length,
            separatorBuilder: (_, __) => const SizedBox(width: 12),
            itemBuilder: (context, index) {
              final category = menuProvider.categories[index];
              final isSelected = _selectedCategory == category;
              return Center(
                child: InkWell(
                  onTap: () => setState(() => _selectedCategory = category),
                  borderRadius: BorderRadius.circular(30),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 24, vertical: 12),
                    decoration: BoxDecoration(
                      color:
                          isSelected ? AppColors.primary : Colors.transparent,
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                          color: isSelected
                              ? AppColors.primary
                              : AppColors.outlineVariant),
                    ),
                    child: Text(
                      category,
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                            color: isSelected
                                ? AppColors.onPrimary
                                : AppColors.onSurface,
                            fontSize: 14,
                          ),
                    ),
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 32),

        // Product Grid
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: LayoutBuilder(
              builder: (context, constraints) {
                int crossAxisCount = constraints.maxWidth > 1000
                    ? 3
                    : (constraints.maxWidth > 600 ? 2 : 1);

                if (products.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(80.0),
                    child: Center(
                        child: Text('No products found in this category.')),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: crossAxisCount,
                    childAspectRatio: 0.75,
                    crossAxisSpacing: 24,
                    mainAxisSpacing: 24,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) =>
                      ProductCard(product: products[index]),
                );
              },
            ),
          ),
        ),
        const SizedBox(height: 80),
      ],
    );
  }
}
