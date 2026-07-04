import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../widgets/glass_container.dart';
import '../../../core/constants/app_colors.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _buildHeroSection(context),
        _buildCategoriesGrid(context),
        _buildChefsRecommendations(context),
        _buildStandardsSection(context),
      ],
    );
  }

  Widget _buildHeroSection(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      height: size.height * 0.85,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
            imageUrl:
                'https://images.unsplash.com/photo-1544025162-811114cd6e98?q=80&w=2000',
            fit: BoxFit.cover,
          ),
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  AppColors.background.withOpacity(0.9),
                  AppColors.background.withOpacity(0.6),
                  AppColors.background,
                ],
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: size.width > 800 ? 150 : 100,
                    height: size.width > 800 ? 150 : 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(
                          color: AppColors.primary.withOpacity(0.3), width: 2),
                      color: AppColors.surface.withOpacity(0.5),
                    ),
                    child: const Icon(Icons.restaurant,
                        size: 50, color: AppColors.primary),
                  ),
                  const SizedBox(height: 24),
                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: Theme.of(context).textTheme.displayLarge,
                      children: [
                        const TextSpan(text: 'The Second Home for\n'),
                        TextSpan(
                            text: 'Your Cravings',
                            style: TextStyle(
                                color: AppColors.primary,
                                shadows: [
                                  Shadow(
                                      color: AppColors.primary.withOpacity(0.3),
                                      blurRadius: 10)
                                ])),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text(
                    'Experience the primal satisfaction of authentic BBQ and the\nsophisticated plating of continental cuisine.',
                    style: Theme.of(context)
                        .textTheme
                        .bodyLarge
                        ?.copyWith(color: AppColors.onSurfaceVariant),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.restaurant_menu),
                        label: const Text('Order Now'),
                        onPressed: () => context.go('/menu'),
                        style: ElevatedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 32, vertical: 20)),
                      ),
                      const SizedBox(width: 16),
                      OutlinedButton(
                        onPressed: () => context.go('/menu'),
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: AppColors.primary),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 32, vertical: 20),
                        ),
                        child: Text('View Menu',
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                    color: AppColors.primary, fontSize: 16)),
                      )
                    ],
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildCategoriesGrid(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            Text('Culinary Experiences',
                style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 8),
            Container(width: 60, height: 2, color: AppColors.primary),
            const SizedBox(height: 40),
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isDesktop ? 4 : 2,
              crossAxisSpacing: 20,
              mainAxisSpacing: 20,
              children: [
                _CategoryBentoCard(
                    title: 'Signature BBQ',
                    icon: Icons.whatshot,
                    image:
                        'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?q=80&w=500'),
                _CategoryBentoCard(
                    title: 'Continental',
                    icon: Icons.restaurant,
                    image:
                        'https://images.unsplash.com/photo-1544025162-811114cd6e98?q=80&w=500'),
                _CategoryBentoCard(
                    title: 'Steaks',
                    icon: Icons.lunch_dining,
                    image:
                        'https://images.unsplash.com/photo-1594041680534-e8c8cdebd659?q=80&w=500'),
                _CategoryBentoCard(
                    title: 'Seafood',
                    icon: Icons.set_meal,
                    image:
                        'https://images.unsplash.com/photo-1565557623262-b51c2513a641?q=80&w=500'),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildChefsRecommendations(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;
    return Container(
      color: AppColors.surfaceContainerLowest,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Chef\'s Recommendations',
                          style: Theme.of(context).textTheme.headlineLarge),
                      const SizedBox(height: 8),
                      Container(width: 60, height: 2, color: AppColors.primary),
                    ],
                  ),
                  if (isDesktop)
                    TextButton.icon(
                      onPressed: () => context.go('/menu'),
                      icon: const Icon(Icons.arrow_forward,
                          color: AppColors.primary),
                      label: Text('View Full Menu',
                          style: TextStyle(
                              color: AppColors.primary, fontSize: 16)),
                    )
                ],
              ),
              const SizedBox(height: 40),
              // Reusing the Product Card logic we will build in MenuScreen, implemented simply here for Home
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: isDesktop ? 3 : 1,
                crossAxisSpacing: 24,
                mainAxisSpacing: 24,
                childAspectRatio: isDesktop ? 0.8 : 1.2,
                children: [
                  _PromoProductCard(
                      name: 'Royal Mixed BBQ',
                      price: 45.0,
                      image:
                          'https://images.unsplash.com/photo-1555939594-58d7cb561ad1?q=80&w=500'),
                  _PromoProductCard(
                      name: 'Black Angus Tenderloin',
                      price: 58.0,
                      image:
                          'https://images.unsplash.com/photo-1594041680534-e8c8cdebd659?q=80&w=500'),
                  _PromoProductCard(
                      name: 'Saffron Seafood Linguine',
                      price: 32.0,
                      image:
                          'https://images.unsplash.com/photo-1565557623262-b51c2513a641?q=80&w=500'),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStandardsSection(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 80, horizontal: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1200),
        child: Column(
          children: [
            Text('The Standard of Excellence',
                style: Theme.of(context).textTheme.headlineLarge),
            const SizedBox(height: 16),
            Text(
                'We don\'t just serve food; we curate an environment of warmth and quality.',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: AppColors.onSurfaceVariant),
                textAlign: TextAlign.center),
            const SizedBox(height: 40),
            Flex(
              direction: isDesktop ? Axis.horizontal : Axis.vertical,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _FeatureIconData(Icons.storefront, 'Premium Ingredients',
                    'Sourced daily from top-tier local purveyors.'),
                if (!isDesktop) const SizedBox(height: 24),
                _FeatureIconData(Icons.local_shipping, 'Pristine Delivery',
                    'Packaging designed to maintain heat and integrity.'),
                if (!isDesktop) const SizedBox(height: 24),
                _FeatureIconData(Icons.restaurant, 'Curated Atmosphere',
                    'A sophisticated space that complements robust flavors.'),
              ],
            )
          ],
        ),
      ),
    );
  }
}

class _CategoryBentoCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final String image;
  const _CategoryBentoCard(
      {required this.title, required this.icon, required this.image});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: EdgeInsets.zero,
      onTap: () => context.go('/menu'),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CachedNetworkImage(
              imageUrl: image,
              fit: BoxFit.cover,
              color: Colors.black54,
              colorBlendMode: BlendMode.darken),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: AppColors.primary),
              const SizedBox(height: 12),
              Text(title, style: Theme.of(context).textTheme.titleLarge),
            ],
          )
        ],
      ),
    );
  }
}

class _PromoProductCard extends StatelessWidget {
  final String name;
  final double price;
  final String image;
  const _PromoProductCard(
      {required this.name, required this.price, required this.image});

  @override
  Widget build(BuildContext context) {
    return GlassContainer(
      padding: EdgeInsets.zero,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
              child: CachedNetworkImage(
                  imageUrl: image, fit: BoxFit.cover, width: double.infinity)),
          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                    child: Text(name,
                        style: Theme.of(context).textTheme.titleLarge)),
                Text('\$${price.toStringAsFixed(0)}',
                    style: Theme.of(context)
                        .textTheme
                        .headlineLarge
                        ?.copyWith(color: AppColors.primary)),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class _FeatureIconData extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _FeatureIconData(this.icon, this.title, this.desc);

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: MediaQuery.of(context).size.width > 800 ? 1 : 0,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.primary.withOpacity(0.5)),
                  color: AppColors.surfaceContainerLow),
              child: Icon(icon, size: 36, color: AppColors.primary),
            ),
            const SizedBox(height: 16),
            Text(title,
                style: Theme.of(context).textTheme.titleLarge,
                textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(desc,
                style: Theme.of(context)
                    .textTheme
                    .bodyMedium
                    ?.copyWith(color: AppColors.onSurfaceVariant),
                textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
