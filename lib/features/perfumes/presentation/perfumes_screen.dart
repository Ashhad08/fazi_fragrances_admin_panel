import 'dart:math';

import 'package:fazi_fragrances_admin_panel/core/extensions/build_context_x.dart';
import 'package:fazi_fragrances_admin_panel/features/perfumes/application/perfume_controller.dart';
import 'package:fazi_fragrances_admin_panel/features/perfumes/domain/perfume.dart';
import 'package:fazi_fragrances_admin_panel/shared/widgets/page_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class PerfumesScreen extends ConsumerWidget {
  const PerfumesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final perfumes = ref.watch(perfumeControllerProvider);

    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PageHeader(
            title: strings.text('perfumes'),
            subtitle: strings.text('managePerfumes'),
            action: FilledButton.icon(
              onPressed: () => showDialog<void>(
                context: context,
                builder: (_) => const PerfumeFormDialog(),
              ),
              icon: const Icon(Icons.add),
              label: Text(strings.text('addPerfume')),
            ),
          ),
          const SizedBox(height: 24),
          if (perfumes.isEmpty)
            Padding(
              padding: const EdgeInsets.only(top: 24),
              child: Text(strings.text('noItems')),
            )
          else
            for (final perfume in perfumes)
              Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: _PerfumeCard(perfume: perfume),
              ),
        ],
      ),
    );
  }
}

class _PerfumeCard extends ConsumerWidget {
  const _PerfumeCard({required this.perfume});

  final Perfume perfume;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              runAlignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 16,
              runSpacing: 16,
              children: [
                SizedBox(
                  width: 520,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${perfume.nameEn} • ${perfume.nameUr}',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '${perfume.brand} • ${perfume.type.name}',
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      onPressed: () => showDialog<void>(
                        context: context,
                        builder: (_) => PerfumeFormDialog(existing: perfume),
                      ),
                      icon: const Icon(Icons.edit_outlined),
                      label: Text(strings.text('editPerfume')),
                    ),
                    OutlinedButton.icon(
                      onPressed: () async {
                        final shouldDelete = await showDialog<bool>(
                          context: context,
                          builder: (dialogContext) => AlertDialog(
                            title: Text(strings.text('deletePerfume')),
                            content: Text(strings.text('deleteConfirmation')),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(dialogContext, false),
                                child: Text(strings.text('cancel')),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(dialogContext, true),
                                child: Text(strings.text('delete')),
                              ),
                            ],
                          ),
                        );

                        if (shouldDelete == true) {
                          ref
                              .read(perfumeControllerProvider.notifier)
                              .deletePerfume(perfume.id);
                        }
                      },
                      icon: const Icon(Icons.delete_outline),
                      label: Text(strings.text('delete')),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(perfume.descriptionEn),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                Chip(label: Text(perfume.gender.name)),
                Chip(label: Text(perfume.topNotes)),
                Chip(label: Text(perfume.middleNotes)),
                Chip(label: Text(perfume.baseNotes)),
              ],
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final variant in perfume.variants)
                  Container(
                    width: 220,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: Theme.of(context)
                          .colorScheme
                          .primary
                          .withValues(alpha: 0.06),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${variant.size.code} • PKR ${variant.pricePkr}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        SwitchListTile.adaptive(
                          contentPadding: EdgeInsets.zero,
                          value: variant.inStock,
                          onChanged: (_) {
                            ref
                                .read(perfumeControllerProvider.notifier)
                                .toggleVariantStock(
                                  perfumeId: perfume.id,
                                  size: variant.size,
                                );
                          },
                          title: Text(
                            variant.inStock
                                ? strings.text('inStock')
                                : strings.text('outOfStock'),
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              strings.text('productImages'),
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final image in perfume.imageUrls) Chip(label: Text(image)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class PerfumeFormDialog extends ConsumerStatefulWidget {
  const PerfumeFormDialog({this.existing, super.key});

  final Perfume? existing;

  @override
  ConsumerState<PerfumeFormDialog> createState() => _PerfumeFormDialogState();
}

class _PerfumeFormDialogState extends ConsumerState<PerfumeFormDialog> {
  late final TextEditingController _nameEnController;
  late final TextEditingController _nameUrController;
  late final TextEditingController _brandController;
  late final TextEditingController _descriptionEnController;
  late final TextEditingController _descriptionUrController;
  late final TextEditingController _topNotesController;
  late final TextEditingController _middleNotesController;
  late final TextEditingController _baseNotesController;
  late final TextEditingController _imagesController;
  late PerfumeGender _gender;
  late PerfumeType _type;
  late final Map<PerfumeSizeOption, bool> _selectedSizes;
  late final Map<PerfumeSizeOption, TextEditingController> _priceControllers;
  late final Map<PerfumeSizeOption, bool> _stockState;

  @override
  void initState() {
    super.initState();
    final perfume = widget.existing;
    _nameEnController = TextEditingController(text: perfume?.nameEn ?? '');
    _nameUrController = TextEditingController(text: perfume?.nameUr ?? '');
    _brandController = TextEditingController(text: perfume?.brand ?? '');
    _descriptionEnController = TextEditingController(
      text: perfume?.descriptionEn ?? '',
    );
    _descriptionUrController = TextEditingController(
      text: perfume?.descriptionUr ?? '',
    );
    _topNotesController = TextEditingController(text: perfume?.topNotes ?? '');
    _middleNotesController = TextEditingController(
      text: perfume?.middleNotes ?? '',
    );
    _baseNotesController = TextEditingController(text: perfume?.baseNotes ?? '');
    _imagesController = TextEditingController(
      text: perfume?.imageUrls.join(', ') ?? '',
    );
    _gender = perfume?.gender ?? PerfumeGender.unisex;
    _type = perfume?.type ?? PerfumeType.boxPack;
    _selectedSizes = {
      for (final size in PerfumeSizeOption.values)
        size: perfume?.variants.any((variant) => variant.size == size) ?? false,
    };
    _priceControllers = {
      for (final size in PerfumeSizeOption.values)
        size: TextEditingController(
          text: perfume?.variants
                  .where((variant) => variant.size == size)
                  .firstOrNull
                  ?.pricePkr
                  .toString() ??
              '',
        ),
    };
    _stockState = {
      for (final size in PerfumeSizeOption.values)
        size: perfume?.variants
                .where((variant) => variant.size == size)
                .firstOrNull
                ?.inStock ??
            true,
    };
  }

  @override
  void dispose() {
    _nameEnController.dispose();
    _nameUrController.dispose();
    _brandController.dispose();
    _descriptionEnController.dispose();
    _descriptionUrController.dispose();
    _topNotesController.dispose();
    _middleNotesController.dispose();
    _baseNotesController.dispose();
    _imagesController.dispose();
    for (final controller in _priceControllers.values) {
      controller.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return AlertDialog(
      insetPadding: const EdgeInsets.all(24),
      title: Text(
        widget.existing == null
            ? strings.text('addPerfume')
            : strings.text('editPerfume'),
      ),
      content: SizedBox(
        width: min(MediaQuery.sizeOf(context).width - 48, 840),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _field(_nameEnController, strings.text('nameEnglish')),
              _gap(),
              _field(_nameUrController, strings.text('nameUrdu')),
              _gap(),
              _field(_brandController, strings.text('brand')),
              _gap(),
              _field(
                _descriptionEnController,
                strings.text('descriptionEnglish'),
                maxLines: 3,
              ),
              _gap(),
              _field(
                _descriptionUrController,
                strings.text('descriptionUrdu'),
                maxLines: 3,
              ),
              _gap(),
              _field(_topNotesController, strings.text('topNotes')),
              _gap(),
              _field(_middleNotesController, strings.text('middleNotes')),
              _gap(),
              _field(_baseNotesController, strings.text('baseNotes')),
              _gap(),
              Row(
                children: [
                  Expanded(
                    child: DropdownButtonFormField<PerfumeGender>(
                      initialValue: _gender,
                      items: PerfumeGender.values
                          .map(
                            (gender) => DropdownMenuItem(
                              value: gender,
                              child: Text(gender.name),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(() {
                        if (value != null) {
                          _gender = value;
                        }
                      }),
                      decoration: InputDecoration(
                        labelText: strings.text('gender'),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: DropdownButtonFormField<PerfumeType>(
                      initialValue: _type,
                      items: PerfumeType.values
                          .map(
                            (type) => DropdownMenuItem(
                              value: type,
                              child: Text(type.name),
                            ),
                          )
                          .toList(),
                      onChanged: (value) => setState(() {
                        if (value != null) {
                          _type = value;
                        }
                      }),
                      decoration: InputDecoration(
                        labelText: strings.text('type'),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 18),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  strings.text('sizes'),
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ),
              const SizedBox(height: 12),
              for (final size in PerfumeSizeOption.values)
                Padding(
                  padding: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Checkbox(
                        value: _selectedSizes[size],
                        onChanged: (value) => setState(() {
                          _selectedSizes[size] = value ?? false;
                        }),
                      ),
                      SizedBox(width: 90, child: Text(size.code)),
                      Expanded(
                        child: TextField(
                          controller: _priceControllers[size],
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(
                            labelText: strings.text('price'),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Switch(
                        value: _stockState[size] ?? true,
                        onChanged: (value) => setState(() {
                          _stockState[size] = value;
                        }),
                      ),
                    ],
                  ),
                ),
              _field(
                _imagesController,
                strings.text('imageUrlsHint'),
                maxLines: 3,
              ),
            ],
          ),
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(strings.text('cancel')),
        ),
        FilledButton(
          onPressed: _save,
          child: Text(strings.text('save')),
        ),
      ],
    );
  }

  Widget _field(
    TextEditingController controller,
    String label, {
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      decoration: InputDecoration(labelText: label),
    );
  }

  SizedBox _gap() => const SizedBox(height: 12);

  void _save() {
    final variants = [
      for (final size in PerfumeSizeOption.values)
        if (_selectedSizes[size] ?? false)
          PerfumeVariant(
            size: size,
            pricePkr: int.tryParse(_priceControllers[size]?.text ?? '') ?? 0,
            inStock: _stockState[size] ?? true,
          ),
    ];

    final perfume = Perfume(
      id: widget.existing?.id ?? '${DateTime.now().millisecondsSinceEpoch}',
      nameEn: _nameEnController.text.trim(),
      nameUr: _nameUrController.text.trim(),
      brand: _brandController.text.trim(),
      descriptionEn: _descriptionEnController.text.trim(),
      descriptionUr: _descriptionUrController.text.trim(),
      topNotes: _topNotesController.text.trim(),
      middleNotes: _middleNotesController.text.trim(),
      baseNotes: _baseNotesController.text.trim(),
      gender: _gender,
      type: _type,
      variants: variants,
      imageUrls: _imagesController.text
          .split(',')
          .map((item) => item.trim())
          .where((item) => item.isNotEmpty)
          .toList(),
    );

    ref.read(perfumeControllerProvider.notifier).savePerfume(perfume);
    if (mounted) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(context.strings.text('perfumeSaved'))),
      );
    }
  }
}

extension<T> on Iterable<T> {
  T? get firstOrNull => isEmpty ? null : first;
}
