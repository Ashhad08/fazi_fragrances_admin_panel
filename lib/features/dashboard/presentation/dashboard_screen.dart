import 'package:fazi_fragrances_admin_panel/core/extensions/build_context_x.dart';
import 'package:fazi_fragrances_admin_panel/features/categories/application/category_controller.dart';
import 'package:fazi_fragrances_admin_panel/features/perfumes/application/perfume_controller.dart';
import 'package:fazi_fragrances_admin_panel/features/perfumes/domain/perfume.dart';
import 'package:fazi_fragrances_admin_panel/shared/widgets/page_header.dart';
import 'package:fazi_fragrances_admin_panel/shared/widgets/stat_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final perfumes = ref.watch(perfumeControllerProvider);
    final categories = ref.watch(categoryControllerProvider);
    final available = perfumes
        .expand((perfume) => perfume.variants)
        .where((variant) => variant.inStock)
        .length;
    final outOfStock = perfumes
        .expand((perfume) => perfume.variants)
        .where((variant) => !variant.inStock)
        .length;

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: strings.text('dashboard'),
            subtitle: strings.text('catalogHighlights'),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: 240,
                child: StatCard(
                  title: strings.text('totalPerfumes'),
                  value: '${perfumes.length}',
                  caption: strings.text('activeCatalog'),
                  icon: Icons.local_mall_outlined,
                ),
              ),
              SizedBox(
                width: 240,
                child: StatCard(
                  title: strings.text('availableSizes'),
                  value: '$available',
                  caption: strings.text('inventoryMix'),
                  icon: Icons.inventory_2_outlined,
                ),
              ),
              SizedBox(
                width: 240,
                child: StatCard(
                  title: strings.text('outOfStockSizes'),
                  value: '$outOfStock',
                  caption: strings.text('inventoryStatus'),
                  icon: Icons.remove_shopping_cart_outlined,
                ),
              ),
              SizedBox(
                width: 240,
                child: StatCard(
                  title: strings.text('totalCategories'),
                  value: '${categories.brands.length + categories.genders.length}',
                  caption: strings.text('collection'),
                  icon: Icons.category_outlined,
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: 420,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.text('quickActions'),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 12),
                        _ActionTile(
                          icon: Icons.add_box_outlined,
                          title: strings.text('managePerfumes'),
                          subtitle: strings.text('catalogHighlights'),
                        ),
                        _ActionTile(
                          icon: Icons.category_outlined,
                          title: strings.text('manageCategories'),
                          subtitle: strings.text('brands'),
                        ),
                        _ActionTile(
                          icon: Icons.settings_outlined,
                          title: strings.text('configureSettings'),
                          subtitle: strings.text('whatsAppNumber'),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: 520,
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          strings.text('inventoryStatus'),
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 14),
                        for (final perfume in perfumes.take(3))
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: _InventoryRow(perfume: perfume),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  final IconData icon;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon),
      title: Text(title),
      subtitle: Text(subtitle),
    );
  }
}

class _InventoryRow extends StatelessWidget {
  const _InventoryRow({required this.perfume});

  final Perfume perfume;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(perfume.nameEn),
                const SizedBox(height: 4),
                Text(perfume.brand, style: Theme.of(context).textTheme.bodySmall),
              ],
            ),
          ),
          Wrap(
            spacing: 8,
            children: [
              for (final variant in perfume.variants)
                Chip(
                  label: Text(
                    '${variant.size.code} • ${variant.inStock ? 'In' : 'Out'}',
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}
