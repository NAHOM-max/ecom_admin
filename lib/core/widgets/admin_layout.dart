import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import '../../app/di/providers.dart';
import '../../core/constants/routes.dart';

class AdminLayout extends ConsumerWidget {
  final Widget child;

  const AdminLayout({super.key, required this.child});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final currentRoute = ref.watch(navigationProvider);

    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            extended: MediaQuery.of(context).size.width > 800,
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.dashboard_outlined),
                selectedIcon: Icon(Icons.dashboard),
                label: Text('Dashboard'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.inventory_2_outlined),
                selectedIcon: Icon(Icons.inventory_2),
                label: Text('Products'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.shopping_cart_outlined),
                selectedIcon: Icon(Icons.shopping_cart),
                label: Text('Orders'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.payment_outlined),
                selectedIcon: Icon(Icons.payment),
                label: Text('Transactions'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.assignment_return_outlined),
                selectedIcon: Icon(Icons.assignment_return),
                label: Text('Refunds'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.person_outline),
                selectedIcon: Icon(Icons.person),
                label: Text('Profile'),
              ),
            ],
            selectedIndex: _getSelectedIndex(currentRoute),
            onDestinationSelected: (index) {
              final route = _getRouteFromIndex(index);
              ref.read(navigationProvider.notifier).navigateTo(route);
              context.go(route);
            },
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(child: child),
        ],
      ),
    );
  }

  int _getSelectedIndex(String route) {
    switch (route) {
      case Routes.dashboard:
        return 0;
      case Routes.products:
        return 1;
      case Routes.orders:
        return 2;
      case Routes.transactions:
        return 3;
      case Routes.refunds:
        return 4;
      case Routes.profile:
        return 5;
      default:
        return 0;
    }
  }

  String _getRouteFromIndex(int index) {
    switch (index) {
      case 0:
        return Routes.dashboard;
      case 1:
        return Routes.products;
      case 2:
        return Routes.orders;
      case 3:
        return Routes.transactions;
      case 4:
        return Routes.refunds;
      case 5:
        return Routes.profile;
      default:
        return Routes.dashboard;
    }
  }
}