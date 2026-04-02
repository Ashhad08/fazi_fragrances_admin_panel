import 'package:fazi_fragrances_admin_panel/features/categories/domain/category_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final categoryControllerProvider =
    NotifierProvider<CategoryController, CategoryState>(CategoryController.new);

class CategoryController extends Notifier<CategoryState> {
  @override
  CategoryState build() {
    return const CategoryState(
      brands: ['Fazi Reserve', 'Maison Fazi', 'Atelier Noir'],
      genders: ['Men', 'Women', 'Unisex'],
    );
  }

  void addBrand(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || state.brands.contains(trimmed)) {
      return;
    }
    state = state.copyWith(brands: [...state.brands, trimmed]);
  }

  void removeBrand(String value) {
    state = state.copyWith(
      brands: state.brands.where((item) => item != value).toList(),
    );
  }

  void addGender(String value) {
    final trimmed = value.trim();
    if (trimmed.isEmpty || state.genders.contains(trimmed)) {
      return;
    }
    state = state.copyWith(genders: [...state.genders, trimmed]);
  }

  void removeGender(String value) {
    state = state.copyWith(
      genders: state.genders.where((item) => item != value).toList(),
    );
  }
}
