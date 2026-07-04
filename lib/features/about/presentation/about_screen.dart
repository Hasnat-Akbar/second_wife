import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../widgets/glass_container.dart';
import '../../../core/constants/app_colors.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Padding(
      padding: const EdgeInsets.only(top: 120, bottom: 80, left: 24, right: 24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text('Our Story',
                  style: Theme.of(context)
                      .textTheme
                      .displayLarge
                      ?.copyWith(color: AppColors.primary)),
              const SizedBox(height: 16),
              Text(
                'A symphony of smoke and sophisticated continental flavors.',
                style: Theme.of(context)
                    .textTheme
                    .bodyLarge
                    ?.copyWith(color: AppColors.onSurfaceVariant),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 60),
              GlassContainer(
                padding: EdgeInsets.zero,
                child: Flex(
                  direction: isDesktop ? Axis.horizontal : Axis.vertical,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Image Half
                    Expanded(
                      flex: isDesktop ? 1 : 0,
                      child: isDesktop
                          ? CachedNetworkImage(
                              imageUrl:
                                  'https://images.unsplash.com/photo-1544025162-811114cd6e98?q=80&w=1200',
                              fit: BoxFit.cover,
                            )
                          : SizedBox(
                              height: 300,
                              child: CachedNetworkImage(
                                imageUrl:
                                    'https://images.unsplash.com/photo-1544025162-811114cd6e98?q=80&w=1200',
                                fit: BoxFit.cover,
                              ),
                            ),
                    ),
                    // Text Half
                    Expanded(
                      flex: isDesktop ? 1 : 0,
                      child: Padding(
                        padding: EdgeInsets.all(isDesktop ? 60.0 : 32.0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text('The Ember\'s Calling',
                                style:
                                    Theme.of(context).textTheme.headlineLarge),
                            const SizedBox(height: 24),
                            Text(
                              'Forged in the heart of traditional BBQ and refined by continental culinary arts, The Second Wife is more than a restaurant—it\'s a tribute to the transformative power of fire.\n\nWe believe in the slow roast, the perfect sear, and the intricate plating that bridges the gap between primal satisfaction and modern sophistication.',
                              style: Theme.of(context)
                                  .textTheme
                                  .bodyLarge
                                  ?.copyWith(
                                      color: AppColors.onSurfaceVariant,
                                      height: 1.8),
                            ),
                            const SizedBox(height: 32),
                            Container(
                              padding: const EdgeInsets.only(left: 16),
                              decoration: const BoxDecoration(
                                border: Border(
                                    left: BorderSide(
                                        color: AppColors.primary, width: 4)),
                              ),
                              child: Text(
                                '"We don\'t just serve food; we curate an environment of warmth and absolute quality."',
                                style: Theme.of(context)
                                    .textTheme
                                    .titleLarge
                                    ?.copyWith(fontStyle: FontStyle.italic),
                              ),
                            )
                          ],
                        ),
                      ),
                    )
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
