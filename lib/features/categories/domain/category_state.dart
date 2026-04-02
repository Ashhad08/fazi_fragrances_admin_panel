class CategoryState {
  const CategoryState({
    required this.brands,
    required this.genders,
  });

  final List<String> brands;
  final List<String> genders;

  CategoryState copyWith({
    List<String>? brands,
    List<String>? genders,
  }) {
    return CategoryState(
      brands: brands ?? this.brands,
      genders: genders ?? this.genders,
    );
  }
}
