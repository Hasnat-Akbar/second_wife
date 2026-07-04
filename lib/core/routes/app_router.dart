import 'package:go_router/go_router.dart';

import '../../widgets/responsive_scaffold.dart';
import '../../features/home/presentation/home_screen.dart';
import '../../features/menu/presentation/menu_screen.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/checkout/presentation/checkout_screen.dart';
import '../../features/about/presentation/about_screen.dart';
import '../../features/gallery/presentation/gallery_screen.dart';
import '../../features/contact/presentation/contact_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: [
      ShellRoute(
        builder: (context, state, child) {
          // Checkout handles its own minimal scaffold to prevent users
          // from navigating away mid-purchase (as seen in the HTML).
          if (state.matchedLocation == '/checkout') {
            return child;
          }
          return ResponsiveScaffold(body: child);
        },
        routes: [
          GoRoute(path: '/', builder: (context, state) => const HomeScreen()),
          GoRoute(
              path: '/menu', builder: (context, state) => const MenuScreen()),
          GoRoute(
              path: '/cart', builder: (context, state) => const CartScreen()),
          GoRoute(
              path: '/about', builder: (context, state) => const AboutScreen()),
          GoRoute(
              path: '/gallery',
              builder: (context, state) => const GalleryScreen()),
          GoRoute(
              path: '/contact',
              builder: (context, state) => const ContactScreen()),
        ],
      ),
      GoRoute(
          path: '/checkout',
          builder: (context, state) => const CheckoutScreen()),
    ],
  );
}
