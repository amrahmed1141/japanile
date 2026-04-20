import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/cart_repo.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final CartRepo cartRepo;

  CartCubit({required this.cartRepo}) : super(CartInitial());

  Future<void> loadCart() async {
    emit(CartLoading());
    try {
      final items = await cartRepo.getCartItems();
      emit(CartLoaded(items: items));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> addToCart(String productId, int quantity) async {
    try {
      await cartRepo.addToCart(productId, quantity);
      await loadCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> updateQuantity(String cartItemId, int quantity) async {
    try {
      await cartRepo.updateQuantity(cartItemId, quantity);
      await loadCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> removeFromCart(String cartItemId) async {
    try {
      await cartRepo.removeFromCart(cartItemId);
      await loadCart();
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }

  Future<void> clearCart() async {
    try {
      await cartRepo.clearCart();
      emit(CartLoaded(items: []));
    } catch (e) {
      emit(CartError(e.toString()));
    }
  }
}
