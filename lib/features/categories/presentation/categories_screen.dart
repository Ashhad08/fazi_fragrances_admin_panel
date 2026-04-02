import 'package:fazi_fragrances_admin_panel/core/extensions/build_context_x.dart';
import 'package:fazi_fragrances_admin_panel/features/categories/application/category_controller.dart';
import 'package:fazi_fragrances_admin_panel/shared/widgets/page_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CategoriesScreen extends ConsumerStatefulWidget {
  const CategoriesScreen({super.key});

  @override
  ConsumerState<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends ConsumerState<CategoriesScreen> {
  final _brandController = TextEditingController();
  final _genderController = TextEditingController();

  @override
  void dispose() {
    _brandController.dispose();
    _genderController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final state = ref.watch(categoryControllerProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: strings.text('categories'),
            subtitle: strings.text('manageCategories'),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              SizedBox(
                width: 460,
                child: _CategoryPanel(
                  title: strings.text('brands'),
                  controller: _brandController,
                  buttonLabel: strings.text('addBrand'),
                  values: state.brands,
                  onAdd: () {
                    ref
                        .read(categoryControllerProvider.notifier)
                        .addBrand(_brandController.text);
                    _brandController.clear();
                    _showSavedMessage();
                  },
                  onDelete: (value) {
                    ref.read(categoryControllerProvider.notifier).removeBrand(value);
                  },
                ),
              ),
              SizedBox(
                width: 460,
                child: _CategoryPanel(
                  title: strings.text('genderTags'),
                  controller: _genderController,
                  buttonLabel: strings.text('addGenderTag'),
                  values: state.genders,
                  onAdd: () {
                    ref
                        .read(categoryControllerProvider.notifier)
                        .addGender(_genderController.text);
                    _genderController.clear();
                    _showSavedMessage();
                  },
                  onDelete: (value) {
                    ref.read(categoryControllerProvider.notifier).removeGender(value);
                  },
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _showSavedMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(context.strings.text('brandSaved'))),
    );
  }
}

class _CategoryPanel extends StatelessWidget {
  const _CategoryPanel({
    required this.title,
    required this.controller,
    required this.buttonLabel,
    required this.values,
    required this.onAdd,
    required this.onDelete,
  });

  final String title;
  final TextEditingController controller;
  final String buttonLabel;
  final List<String> values;
  final VoidCallback onAdd;
  final ValueChanged<String> onDelete;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: controller,
                    decoration: InputDecoration(labelText: title),
                  ),
                ),
                const SizedBox(width: 12),
                FilledButton(onPressed: onAdd, child: Text(buttonLabel)),
              ],
            ),
            const SizedBox(height: 20),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final value in values)
                  Chip(
                    label: Text(value),
                    onDeleted: () => onDelete(value),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
