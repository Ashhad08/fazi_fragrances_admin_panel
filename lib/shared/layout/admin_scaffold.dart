import 'package:fazi_fragrances_admin_panel/core/extensions/build_context_x.dart';
import 'package:fazi_fragrances_admin_panel/core/localization/locale_controller.dart';
import 'package:fazi_fragrances_admin_panel/core/theme/theme_controller.dart';
import 'package:fazi_fragrances_admin_panel/features/auth/application/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class AdminScaffold extends ConsumerWidget {
  const AdminScaffold({
    required this.child,
    super.key,
  });

  final Widget child;

  static const _items = [
    _NavItem(labelKey: 'dashboard', icon: Icons.space_dashboard_outlined, path: '/dashboard'),
    _NavItem(labelKey: 'perfumes', icon: Icons.local_mall_outlined, path: '/perfumes'),
    _NavItem(labelKey: 'categories', icon: Icons.category_outlined, path: '/categories'),
    _NavItem(labelKey: 'settings', icon: Icons.settings_outlined, path: '/settings'),
  ];

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final location = GoRouterState.of(context).matchedLocation;
    final selectedIndex = _items.indexWhere((item) => item.path == location);
    final theme = Theme.of(context);

    return Directionality(
      textDirection: strings.textDirection,
      child: Scaffold(
        appBar: AppBar(
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(strings.text('appName')),
              Text(
                strings.text('responsiveHint'),
                style: theme.textTheme.bodySmall,
              ),
            ],
          ),
          actions: [
            IconButton(
              tooltip: strings.text('theme'),
              onPressed: () {
                ref.read(themeControllerProvider.notifier).toggle();
              },
              icon: const Icon(Icons.contrast_outlined),
            ),
            IconButton(
              tooltip: strings.text('language'),
              onPressed: () {
                ref.read(localeControllerProvider.notifier).toggle();
              },
              icon: const Icon(Icons.translate_outlined),
            ),
            TextButton.icon(
              onPressed: () {
                ref.read(authControllerProvider.notifier).signOut();
                context.go('/login');
              },
              icon: const Icon(Icons.logout),
              label: Text(strings.text('logout')),
            ),
            const SizedBox(width: 12),
          ],
        ),
        drawer: MediaQuery.sizeOf(context).width < 980
            ? Drawer(
                child: SafeArea(
                  child: _NavigationList(
                    items: _items,
                    selectedIndex: selectedIndex,
                  ),
                ),
              )
            : null,
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (MediaQuery.sizeOf(context).width >= 980)
                  SizedBox(
                    width: 260,
                    child: Card(
                      child: Padding(
                        padding: const EdgeInsets.all(16),
                        child: _NavigationList(
                          items: _items,
                          selectedIndex: selectedIndex,
                        ),
                      ),
                    ),
                  ),
                if (MediaQuery.sizeOf(context).width >= 980)
                  const SizedBox(width: 16),
                Expanded(
                  child: Card(
                    clipBehavior: Clip.antiAlias,
                    child: Padding(
                      padding: const EdgeInsets.all(20),
                      child: child,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavigationList extends StatelessWidget {
  const _NavigationList({
    required this.items,
    required this.selectedIndex,
  });

  final List<_NavItem> items;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          strings.text('collection'),
          style: Theme.of(context).textTheme.titleLarge,
        ),
        const SizedBox(height: 16),
        for (var i = 0; i < items.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              selected: i == selectedIndex,
              selectedTileColor:
                  Theme.of(context).colorScheme.primary.withValues(alpha: 0.12),
              leading: Icon(items[i].icon),
              title: Text(strings.text(items[i].labelKey)),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              onTap: () => context.go(items[i].path),
            ),
          ),
      ],
    );
  }
}

class _NavItem {
  const _NavItem({
    required this.labelKey,
    required this.icon,
    required this.path,
  });

  final String labelKey;
  final IconData icon;
  final String path;
}
