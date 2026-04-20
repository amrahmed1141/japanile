import 'package:equatable/equatable.dart';

abstract class FavoritesState extends Equatable {}

class FavoritesInitial extends FavoritesState {
  @override
  List<Object?> get props => [];
}

class FavoritesLoading extends FavoritesState {
  @override
  List<Object?> get props => [];
}

class FavoritesLoaded extends FavoritesState {
  final List<String> favoriteIds;

  FavoritesLoaded({required this.favoriteIds});

  @override
  List<Object> get props => [favoriteIds];
}

class FavoritesError extends FavoritesState {
  final String message;

  FavoritesError(this.message);

  @override
  List<Object> get props => [message];
}
