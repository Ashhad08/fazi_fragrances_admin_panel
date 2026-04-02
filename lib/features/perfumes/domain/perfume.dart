enum PerfumeGender { men, women, unisex }

enum PerfumeType { boxPack, decanted }

enum PerfumeSizeOption { fiveMl, tenMl, thirtyMl, fiftyMl }

class PerfumeVariant {
  const PerfumeVariant({
    required this.size,
    required this.pricePkr,
    required this.inStock,
  });

  final PerfumeSizeOption size;
  final int pricePkr;
  final bool inStock;

  PerfumeVariant copyWith({
    PerfumeSizeOption? size,
    int? pricePkr,
    bool? inStock,
  }) {
    return PerfumeVariant(
      size: size ?? this.size,
      pricePkr: pricePkr ?? this.pricePkr,
      inStock: inStock ?? this.inStock,
    );
  }
}

class Perfume {
  const Perfume({
    required this.id,
    required this.nameEn,
    required this.nameUr,
    required this.brand,
    required this.descriptionEn,
    required this.descriptionUr,
    required this.topNotes,
    required this.middleNotes,
    required this.baseNotes,
    required this.gender,
    required this.type,
    required this.variants,
    required this.imageUrls,
  });

  final String id;
  final String nameEn;
  final String nameUr;
  final String brand;
  final String descriptionEn;
  final String descriptionUr;
  final String topNotes;
  final String middleNotes;
  final String baseNotes;
  final PerfumeGender gender;
  final PerfumeType type;
  final List<PerfumeVariant> variants;
  final List<String> imageUrls;

  Perfume copyWith({
    String? id,
    String? nameEn,
    String? nameUr,
    String? brand,
    String? descriptionEn,
    String? descriptionUr,
    String? topNotes,
    String? middleNotes,
    String? baseNotes,
    PerfumeGender? gender,
    PerfumeType? type,
    List<PerfumeVariant>? variants,
    List<String>? imageUrls,
  }) {
    return Perfume(
      id: id ?? this.id,
      nameEn: nameEn ?? this.nameEn,
      nameUr: nameUr ?? this.nameUr,
      brand: brand ?? this.brand,
      descriptionEn: descriptionEn ?? this.descriptionEn,
      descriptionUr: descriptionUr ?? this.descriptionUr,
      topNotes: topNotes ?? this.topNotes,
      middleNotes: middleNotes ?? this.middleNotes,
      baseNotes: baseNotes ?? this.baseNotes,
      gender: gender ?? this.gender,
      type: type ?? this.type,
      variants: variants ?? this.variants,
      imageUrls: imageUrls ?? this.imageUrls,
    );
  }
}

extension PerfumeSizeOptionX on PerfumeSizeOption {
  String get code {
    switch (this) {
      case PerfumeSizeOption.fiveMl:
        return '5ml';
      case PerfumeSizeOption.tenMl:
        return '10ml';
      case PerfumeSizeOption.thirtyMl:
        return '30ml';
      case PerfumeSizeOption.fiftyMl:
        return '50ml';
    }
  }
}
