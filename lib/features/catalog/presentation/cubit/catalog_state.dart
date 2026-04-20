import 'package:equatable/equatable.dart';
import '../../data/models/category.dart';
import '../../data/models/product.dart';

abstract class CatalogState extends Equatable {}

class CatalogInitial extends CatalogState {
  @override
  List<Object?> get props => [];
}

class CatalogLoading extends CatalogState {
  @override
  List<Object?> get props => [];
}

class CatalogLoaded extends CatalogState {
  final List<Category> categories;
  final List<Product> products;
  final String? selectedCategoryId;

  CatalogLoaded({
    required this.categories,
    required this.products,
    this.selectedCategoryId,
  });

  @override
  List<Object?> get props => [categories, products, selectedCategoryId];

  CatalogLoaded copyWith({
    List<Category>? categories,
    List<Product>? products,
    String? selectedCategoryId,
  }) {
    return CatalogLoaded(
      categories: categories ?? this.categories,
      products: products ?? this.products,
      selectedCategoryId: selectedCategoryId ?? this.selectedCategoryId,
    );
  }
}

class CatalogError extends CatalogState {
  final String message;

  CatalogError(this.message);

  @override
  List<Object> get props => [message];
}
