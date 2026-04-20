import '../../../../core/supabase/supabase_client.dart';
import '../../../../core/errors/app_failure.dart';
import 'models/cart_item.dart';
import 'cart_repo.dart';

class CartRepoImpl implements CartRepo {
  @override
  Future<List<CartItem>> getCartItems() async {
    try {
      final userId = SupabaseClientManager.client.auth.currentUser?.id;
      if (userId == null) {
        throw const AuthFailure('User not logged in');
      }

      final response = await SupabaseClientManager.client
          .from('cart_items')
          .select()
          .eq('user_id', userId);
      return response.map((json) => CartItem.fromJson(json)).toList();
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<void> addToCart(String productId, int quantity) async {
    try {
      final userId = SupabaseClientManager.client.auth.currentUser?.id;
      if (userId == null) {
        throw const AuthFailure('User not logged in');
      }

      await SupabaseClientManager.client.from('cart_items').insert({
        'user_id': userId,
        'product_id': productId,
        'quantity': quantity,
      });
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<void> updateQuantity(String cartItemId, int quantity) async {
    try {
      await SupabaseClientManager.client
          .from('cart_items')
          .update({'quantity': quantity}).eq('id', cartItemId);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<void> removeFromCart(String cartItemId) async {
    try {
      await SupabaseClientManager.client
          .from('cart_items')
          .delete()
          .eq('id', cartItemId);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      final userId = SupabaseClientManager.client.auth.currentUser?.id;
      if (userId == null) {
        throw const AuthFailure('User not logged in');
      }

      await SupabaseClientManager.client
          .from('cart_items')
          .delete()
          .eq('user_id', userId);
    } catch (e) {
      throw DatabaseFailure(e.toString());
    }
  }
}
