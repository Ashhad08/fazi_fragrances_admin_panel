import 'package:fazi_fragrances_admin_panel/features/perfumes/domain/perfume.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final perfumeControllerProvider =
    NotifierProvider<PerfumeController, List<Perfume>>(PerfumeController.new);

class PerfumeController extends Notifier<List<Perfume>> {
  @override
  List<Perfume> build() {
    return const [
      Perfume(
        id: '1',
        nameEn: 'Oud Imperial',
        nameUr: 'عود امپیریل',
        brand: 'Fazi Reserve',
        descriptionEn: 'A deep oud profile with resinous warmth.',
        descriptionUr: 'گہری عود خوشبو جس میں ریزن اور گرمائش شامل ہے۔',
        topNotes: 'Saffron, incense',
        middleNotes: 'Rose, patchouli',
        baseNotes: 'Oud, amber, leather',
        gender: PerfumeGender.unisex,
        type: PerfumeType.boxPack,
        variants: [
          PerfumeVariant(size: PerfumeSizeOption.fiveMl, pricePkr: 3500, inStock: true),
          PerfumeVariant(size: PerfumeSizeOption.tenMl, pricePkr: 6200, inStock: true),
          PerfumeVariant(size: PerfumeSizeOption.fiftyMl, pricePkr: 18500, inStock: false),
        ],
        imageUrls: ['hero-oud.png', 'detail-oud.png'],
      ),
      Perfume(
        id: '2',
        nameEn: 'Velvet Bloom',
        nameUr: 'ویلویٹ بلوم',
        brand: 'Maison Fazi',
        descriptionEn: 'Creamy florals wrapped in soft musk.',
        descriptionUr: 'کریمی پھولوں کی خوشبو جو نرم مسک میں لپٹی ہوئی ہے۔',
        topNotes: 'Pear, bergamot',
        middleNotes: 'Jasmine, peony',
        baseNotes: 'Vanilla, musk',
        gender: PerfumeGender.women,
        type: PerfumeType.decanted,
        variants: [
          PerfumeVariant(size: PerfumeSizeOption.fiveMl, pricePkr: 1800, inStock: true),
          PerfumeVariant(size: PerfumeSizeOption.tenMl, pricePkr: 3200, inStock: true),
          PerfumeVariant(size: PerfumeSizeOption.thirtyMl, pricePkr: 8600, inStock: true),
        ],
        imageUrls: ['velvet-front.png'],
      ),
      Perfume(
        id: '3',
        nameEn: 'Cedar Smoke',
        nameUr: 'سیڈر اسموک',
        brand: 'Atelier Noir',
        descriptionEn: 'Smoky woods sharpened with citrus.',
        descriptionUr: 'دھواں دار لکڑی کی خوشبو جسے سٹرس نے تیز کیا ہے۔',
        topNotes: 'Grapefruit, black pepper',
        middleNotes: 'Cedar, violet leaf',
        baseNotes: 'Vetiver, smoke',
        gender: PerfumeGender.men,
        type: PerfumeType.boxPack,
        variants: [
          PerfumeVariant(size: PerfumeSizeOption.tenMl, pricePkr: 2900, inStock: false),
          PerfumeVariant(size: PerfumeSizeOption.thirtyMl, pricePkr: 7900, inStock: true),
        ],
        imageUrls: ['cedar-smoke.png'],
      ),
    ];
  }

  void savePerfume(Perfume perfume) {
    final index = state.indexWhere((item) => item.id == perfume.id);
    if (index == -1) {
      state = [...state, perfume];
      return;
    }

    final updated = [...state];
    updated[index] = perfume;
    state = updated;
  }

  void deletePerfume(String id) {
    state = state.where((item) => item.id != id).toList();
  }

  void toggleVariantStock({
    required String perfumeId,
    required PerfumeSizeOption size,
  }) {
    state = [
      for (final perfume in state)
        if (perfume.id == perfumeId)
          perfume.copyWith(
            variants: [
              for (final variant in perfume.variants)
                if (variant.size == size)
                  variant.copyWith(inStock: !variant.inStock)
                else
                  variant,
            ],
          )
        else
          perfume,
    ];
  }
}
