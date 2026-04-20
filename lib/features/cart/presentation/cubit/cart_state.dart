import 'package:equatable/equatable.dart';
import '../../data/models/cart_item.dart';

abstract class CartState extends Equatable {}

class CartInitial extends CartState {
  @override
  List<Object?> get props => [];
}

class CartLoading extends CartState {
  @override
  List<Object?> get props => [];
}

class CartLoaded extends CartState {
  final List<CartItem> items;

  CartLoaded({required this.items});

  double get total => items.fold(0, (sum, item) => sum + item.total);

  @override
  List<Object> get props => [items];
}

class CartError extends CartState {
  final String message;

  CartError(this.message);

  @override
  List<Object> get props => [message];
}
