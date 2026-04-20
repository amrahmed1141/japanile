import '../../../../core/supabase/supabase_client.dart';
import '../../../../core/errors/app_failure.dart';
import 'favorites_repo.dart';

class FavoritesRepoImpl implements FavoritesRepo {
  @override
  Future<List<String>> getFavoriteIds() async {
    try {
      final userId = SupabaseClientManager.client.auth.currentUser?.id;
      if (userId == null) {
        throw const AuthFailure('User not logged in');
      }

      final response = await SupabaseClientManager.client
          .from('favorites')
          .select('product_id')
          .eq('user_id', userId);

      return response.map((item) => item['product_id'] as String).toList();
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<void> addToFavorites(String productId) async {
    try {
      final userId = SupabaseClientManager.client.auth.currentUser?.id;
      if (userId == null) {
        throw const AuthFailure('User not logged in');
      }

      await SupabaseClientManager.client.from('favorites').insert({
        'user_id': userId,
        'product_id': productId,
      });
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<void> removeFromFavorites(String productId) async {
    try {
      final userId = SupabaseClientManager.client.auth.currentUser?.id;
      if (userId == null) {
        throw const AuthFailure('User not logged in');
      }

      await SupabaseClientManager.client
          .from('favorites')
          .delete()
          .eq('user_id', userId)
          .eq('product_id', productId);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<bool> isFavorite(String productId) async {
    try {
      final userId = SupabaseClientManager.client.auth.currentUser?.id;
      if (userId == null) {
        return false;
      }

      final response = await SupabaseClientManager.client
          .from('favorites')
          .select()
          .eq('user_id', userId)
          .eq('product_id', productId);

      return response.isNotEmpty;
    } catch (e) {
      return false;
    }
  }
}
