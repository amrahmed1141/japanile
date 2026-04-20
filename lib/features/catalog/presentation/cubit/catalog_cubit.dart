import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/catalog_repo.dart';
import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  final CatalogRepo catalogRepo;

  CatalogCubit({required this.catalogRepo}) : super(CatalogInitial());

  Future<void> loadCatalog() async {
    emit(CatalogLoading());
    try {
      final categories = await catalogRepo.getCategories();
      final products = await catalogRepo.getProducts();
      emit(CatalogLoaded(
        categories: categories,
        products: products,
      ));
    } catch (e) {
      emit(CatalogError(e.toString()));
    }
  }

  Future<void> selectCategory(String? categoryId) async {
    final currentState = state;
    if (currentState is CatalogLoaded) {
      emit(CatalogLoading());
      try {
        final products = categoryId == null
            ? await catalogRepo.getProducts()
            : await catalogRepo.getProductsByCategory(categoryId);
        emit(CatalogLoaded(
          categories: currentState.categories,
          products: products,
          selectedCategoryId: categoryId,
        ));
      } catch (e) {
        emit(CatalogError(e.toString()));
      }
    }
  }
}
