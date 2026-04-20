import '../../../../core/supabase/supabase_client.dart';
import '../../../../core/errors/app_failure.dart';
import 'models/category.dart';
import 'models/product.dart';
import 'catalog_repo.dart';

class CatalogRepoImpl implements CatalogRepo {
  @override
  Future<List<Category>> getCategories() async {
    try {
      final response =
          await SupabaseClientManager.client.from('categories').select();
      return response.map((json) => Category.fromJson(json)).toList();
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<List<Product>> getProducts() async {
    try {
      final response =
          await SupabaseClientManager.client.from('products').select();
      return response.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<List<Product>> getProductsByCategory(String categoryId) async {
    try {
      final response = await SupabaseClientManager.client
          .from('products')
          .select()
          .eq('category_id', categoryId);
      return response.map((json) => Product.fromJson(json)).toList();
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<Product> getProductById(String id) async {
    try {
      final response = await SupabaseClientManager.client
          .from('products')
          .select()
          .eq('id', id)
          .single();
      return Product.fromJson(response);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
