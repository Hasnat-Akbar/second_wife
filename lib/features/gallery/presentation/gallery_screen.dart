import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../widgets/glass_container.dart';
import '../../../core/constants/app_colors.dart';
import 'dart:ui';

class GalleryScreen extends StatelessWidget {
  const GalleryScreen({super.key});

  final List<String> imageUrls = const [
    'https://images.unsplash.com/photo-1544025162-811114cd6e98?q=80&w=800',
    'https://images.unsplash.com/photo-1514933651103-005eec06c04b?q=80&w=800',
    'https://images.unsplash.com/photo-1555396273-367ea4eb4db5?q=80&w=800',
    'https://images.unsplash.com/photo-1559339352-11d035aa65de?q=80&w=800',
    'https://images.unsplash.com/photo-1546069901-ba9599a7e63c?q=80&w=800',
    'https://images.unsplash.com/photo-1565557623262-b51c2513a641?q=80&w=800',
  ];

  void _openLightbox(BuildContext context, String imageUrl) {
    showDialog(
      context: context,
      barrierColor: Colors.black.withOpacity(0.9),
      builder: (context) => Stack(
        fit: StackFit.expand,
        children: [
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: InteractiveViewer(
              panEnabled: true,
              minScale: 0.5,
              maxScale: 4,
              child: CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.contain,
                placeholder: (context, url) => const Center(
                    child: CircularProgressIndicator(color: AppColors.primary)),
              ),
            ),
          ),
          Positioned(
            top: 40,
            right: 40,
            child: Material(
              color: Colors.transparent,
              child: IconButton(
                icon: const Icon(Icons.close, color: Colors.white, size: 40),
                onPressed: () => Navigator.of(context).pop(),
              ),
            ),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Column(
      children: [
        Container(
          width: double.infinity,
          padding:
              const EdgeInsets.only(top: 120, bottom: 40, left: 24, right: 24),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text('Visual Journey',
                      style: Theme.of(context)
                          .textTheme
                          .displayLarge
                          ?.copyWith(color: AppColors.primary)),
                  const SizedBox(height: 16),
                  Text('A glimpse into our culinary craft and warm ambiance.',
                      style: Theme.of(context)
                          .textTheme
                          .bodyLarge
                          ?.copyWith(color: AppColors.onSurfaceVariant)),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1200),
            child: MasonryGridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: isDesktop ? 3 : 2,
              mainAxisSpacing: 24,
              crossAxisSpacing: 24,
              itemCount: imageUrls.length,
              itemBuilder: (context, index) {
                return MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: () => _openLightbox(context, imageUrls[index]),
                    child: GlassContainer(
                      padding: EdgeInsets.zero,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: CachedNetworkImage(
                          imageUrl: imageUrls[index],
                          fit: BoxFit.cover,
                          placeholder: (context, url) => Container(
                              height: 250, color: AppColors.surfaceVariant),
                        ),
                      ),
                    ),
                  ),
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
