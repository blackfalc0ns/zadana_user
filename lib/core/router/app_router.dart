import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:multivendorsapp/features/home/presentation/views/home_page.dart';
import 'package:multivendorsapp/core/router/navigation_guide.dart';
import 'package:multivendorsapp/features/location/presentation/pages/selecet_address_from_map_page.dart';
import 'package:multivendorsapp/features/location/presentation/pages/start_select_location_page.dart';
import 'package:multivendorsapp/features/navigation/presentation/widgets/floating_navigation_bar.dart';
import 'package:multivendorsapp/features/onbarding/presentation/start_page.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      // Splash/Home
      GoRoute(
        path: AppRoutes.splash,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const StartPage(),
          transitionsBuilder: _slideTransition,
        ),
      ),

            // Navigation
      GoRoute(
        path: AppRoutes.navigation,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const FloatingNavigationBar(),
          transitionsBuilder: _slideTransition,
        ),
      ),

      // Location routes
      GoRoute(
        path: AppRoutes.location,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const StartSelectLocationPage(),
          transitionsBuilder: _slideTransition,
        ),
      ),
      
      GoRoute(
        path: AppRoutes.selectAddress,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const SelectAddressFromMapPage(),
          transitionsBuilder: _slideTransition,
        ),
      ),

      // Auth routes
      GoRoute(
        path: AppRoutes.login,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: Scaffold(
            body: Center(child: Text(AppLocalizations.of(context)!.router_login_screen)),
          ),
          transitionsBuilder: _slideTransition,
        ),
      ),

      GoRoute(
        path: AppRoutes.register,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: Scaffold(
            body: Center(child: Text(AppLocalizations.of(context)!.router_register_screen)),
          ),
          transitionsBuilder: _slideTransition,
        ),
      ),

      // Home
      GoRoute(
        path: AppRoutes.home,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: const HomePage(),
          transitionsBuilder: _slideTransition,
        ),
      ),

      // Vendor detail with id parameter
      GoRoute(
        path: '${AppRoutes.vendorDetail}/:id',
        pageBuilder: (context, state) {
          final vendorId = state.pathParameters['id']!;
          return CustomTransitionPage(
            key: state.pageKey,
            child: Scaffold(
              body: Center(child: Text('${AppLocalizations.of(context)!.router_vendor_detail}: $vendorId')),
            ),
            transitionsBuilder: _slideTransition,
          );
        },
      ),

      // Product detail with id parameter
      GoRoute(
        path: '${AppRoutes.productDetail}/:id',
        pageBuilder: (context, state) {
          final productId = state.pathParameters['id']!;
          return CustomTransitionPage(
            key: state.pageKey,
            child: Scaffold(
              body: Center(child: Text('${AppLocalizations.of(context)!.router_product_detail}: $productId')),
            ),
            transitionsBuilder: _slideTransition,
          );
        },
      ),

      // Cart
      GoRoute(
        path: AppRoutes.cart,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: Scaffold(
            body: Center(child: Text(AppLocalizations.of(context)!.router_cart_screen)),
          ),
          transitionsBuilder: _slideTransition,
        ),
      ),

      // Checkout
      GoRoute(
        path: AppRoutes.checkout,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: Scaffold(
            body: Center(child: Text(AppLocalizations.of(context)!.router_checkout_screen)),
          ),
          transitionsBuilder: _slideTransition,
        ),
      ),

      // Order tracking with id parameter
      GoRoute(
        path: '${AppRoutes.orderTracking}/:id',
        pageBuilder: (context, state) {
          final orderId = state.pathParameters['id']!;
          return CustomTransitionPage(
            key: state.pageKey,
            child: Scaffold(
              body: Center(child: Text('${AppLocalizations.of(context)!.check_connection}: $orderId')),
            ),
            transitionsBuilder: _slideTransition,
          );
        },
      ),

      // Search
      GoRoute(
        path: AppRoutes.search,
        pageBuilder: (context, state) => CustomTransitionPage(
          key: state.pageKey,
          child: Scaffold(
            body: Center(child: Text(AppLocalizations.of(context)!.router_search_screen)),
          ),
          transitionsBuilder: _slideTransition,
        ),
      ),
    ],
  );

  // Custom slide transition
  static Widget _slideTransition(BuildContext context, Animation<double> animation,
      Animation<double> secondaryAnimation, Widget child) {
    const begin = Offset(1.0, 0.0);
    const end = Offset.zero;
    const curve = Curves.easeInOut;

    var tween = Tween(begin: begin, end: end).chain(CurveTween(curve: curve));
    var offsetAnimation = animation.drive(tween);

    return SlideTransition(
      position: offsetAnimation,
      child: child,
    );
  }
}
