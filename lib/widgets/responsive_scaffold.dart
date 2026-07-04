import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import '../core/constants/app_colors.dart';
import '../providers/app_providers.dart';
import 'dart:ui';

class ResponsiveScaffold extends StatelessWidget {
  final Widget body;
  final bool showFooter;

  const ResponsiveScaffold(
      {super.key, required this.body, this.showFooter = true});

  @override
  Widget build(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: _buildTopNav(context, isDesktop),
      endDrawer: isDesktop ? null : _buildMobileDrawer(context),
      body: SingleChildScrollView(
        child: Column(
          children: [
            body,
            if (showFooter) _buildFooter(context, isDesktop),
          ],
        ),
      ),
      floatingActionButton: !isDesktop ? _buildMobileFab(context) : null,
    );
  }

  PreferredSizeWidget _buildTopNav(BuildContext context, bool isDesktop) {
    final cartCount = context.watch<CartProvider>().itemCount;
    return PreferredSize(
      preferredSize: const Size.fromHeight(80),
      child: ClipRRect(
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
          child: Container(
            height: 80,
            decoration: BoxDecoration(
              color: AppColors.surface.withOpacity(0.8),
              border: Border(
                  bottom: BorderSide(
                      color: AppColors.outlineVariant.withOpacity(0.2))),
            ),
            padding: EdgeInsets.symmetric(horizontal: isDesktop ? 40 : 24),
            alignment: Alignment.center,
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1200),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => context.go('/'),
                    child: Text('The Second Wife',
                        style: Theme.of(context)
                            .textTheme
                            .displaySmall
                            ?.copyWith(fontSize: 24, color: AppColors.primary)),
                  ),
                  if (isDesktop)
                    Row(
                      children: [
                        _NavTextButton(title: 'Home', route: '/'),
                        _NavTextButton(title: 'Menu', route: '/menu'),
                        _NavTextButton(title: 'About', route: '/about'),
                        _NavTextButton(title: 'Gallery', route: '/gallery'),
                        _NavTextButton(title: 'Contact', route: '/contact'),
                      ],
                    ),
                  Row(
                    children: [
                      if (isDesktop)
                        TextButton.icon(
                          onPressed: () => context.push('/cart'),
                          icon: const Icon(Icons.shopping_cart,
                              color: AppColors.onSurface),
                          label: Text('Cart ($cartCount)',
                              style:
                                  const TextStyle(color: AppColors.onSurface)),
                        ),
                      if (!isDesktop)
                        Builder(
                          builder: (context) => IconButton(
                            icon: const Icon(Icons.menu,
                                color: AppColors.onSurface),
                            onPressed: () =>
                                Scaffold.of(context).openEndDrawer(),
                          ),
                        ),
                    ],
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildMobileDrawer(BuildContext context) {
    return Drawer(
      backgroundColor: AppColors.surfaceContainerHigh.withOpacity(0.95),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Menu Categories',
                      style: Theme.of(context)
                          .textTheme
                          .headlineLarge
                          ?.copyWith(fontSize: 24, color: AppColors.primary)),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  )
                ],
              ),
              const SizedBox(height: 32),
              _DrawerItem(icon: Icons.home, title: 'Home', route: '/'),
              _DrawerItem(
                  icon: Icons.restaurant_menu, title: 'Menu', route: '/menu'),
              _DrawerItem(
                  icon: Icons.info_outline, title: 'About', route: '/about'),
              _DrawerItem(
                  icon: Icons.photo_library,
                  title: 'Gallery',
                  route: '/gallery'),
              _DrawerItem(
                  icon: Icons.mail_outline,
                  title: 'Contact',
                  route: '/contact'),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () => context.push('/cart'),
                  child: const Text('View Cart'),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMobileFab(BuildContext context) {
    final cartCount = context.watch<CartProvider>().itemCount;
    if (cartCount == 0) return const SizedBox.shrink();
    return FloatingActionButton(
      backgroundColor: AppColors.primary,
      child: Badge(
        label: Text(cartCount.toString()),
        isLabelVisible: cartCount > 0,
        child: const Icon(Icons.shopping_cart, color: AppColors.onPrimary),
      ),
      onPressed: () => context.push('/cart'),
    );
  }

  Widget _buildFooter(BuildContext context, bool isDesktop) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 60, horizontal: 24),
      decoration: const BoxDecoration(
        color: AppColors.surfaceContainerLowest,
        border: Border(
            top: BorderSide(color: AppColors.outlineVariant, width: 0.5)),
      ),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1200),
          child: isDesktop
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: _footerContent(context),
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: _footerContent(context)
                      .map((w) => Padding(
                          padding: const EdgeInsets.only(bottom: 32), child: w))
                      .toList(),
                ),
        ),
      ),
    );
  }

  List<Widget> _footerContent(BuildContext context) {
    return [
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('The Second Wife',
              style: Theme.of(context)
                  .textTheme
                  .displaySmall
                  ?.copyWith(fontSize: 28, color: AppColors.primary)),
          const SizedBox(height: 8),
          Text('B.B.Q & Continental.\nCrafted for Excellence.',
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: AppColors.onSurfaceVariant)),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Legal', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          _FooterLink('Privacy Policy'),
          _FooterLink('Terms of Service'),
          _FooterLink('Refund Policy'),
        ],
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Contact', style: Theme.of(context).textTheme.titleLarge),
          const SizedBox(height: 16),
          _FooterLink('123 Culinary Blvd, Lahore'),
          _FooterLink('+92 300 8881223'),
        ],
      )
    ];
  }
}

class _NavTextButton extends StatelessWidget {
  final String title;
  final String route;
  const _NavTextButton({required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => context.go(route),
      child: Text(title,
          style: Theme.of(context)
              .textTheme
              .titleLarge
              ?.copyWith(fontSize: 16, color: AppColors.onSurfaceVariant)),
    );
  }
}

class _DrawerItem extends StatelessWidget {
  final IconData icon;
  final String title;
  final String route;
  const _DrawerItem(
      {required this.icon, required this.title, required this.route});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon, color: AppColors.primary),
      title: Text(title, style: Theme.of(context).textTheme.titleLarge),
      onTap: () {
        Navigator.pop(context);
        context.go(route);
      },
    );
  }
}

class _FooterLink extends StatelessWidget {
  final String text;
  const _FooterLink(this.text);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8.0),
      child: Text(text,
          style: Theme.of(context)
              .textTheme
              .bodyMedium
              ?.copyWith(color: AppColors.onSurfaceVariant)),
    );
  }
}
