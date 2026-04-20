import 'models/cart_item.dart';

abstract class CartRepo {
  Future<List<CartItem>> getCartItems();
  Future<void> addToCart(String productId, int quantity);
  Future<void> updateQuantity(String cartItemId, int quantity);
  Future<void> removeFromCart(String cartItemId);
  Future<void> clearCart();
}
