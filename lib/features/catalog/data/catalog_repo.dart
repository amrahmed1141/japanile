import 'models/category.dart';
import 'models/product.dart';

abstract class CatalogRepo {
  Future<List<Category>> getCategories();
  Future<List<Product>> getProducts();
  Future<List<Product>> getProductsByCategory(String categoryId);
  Future<Product> getProductById(String id);
}
