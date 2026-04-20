import 'package:flutter_bloc/flutter_bloc.dart';
import '../../data/favorites_repo.dart';
import 'favorites_state.dart';

class FavoritesCubit extends Cubit<FavoritesState> {
  final FavoritesRepo favoritesRepo;

  FavoritesCubit({required this.favoritesRepo}) : super(FavoritesInitial());

  Future<void> loadFavorites() async {
    emit(FavoritesLoading());
    try {
      final favoriteIds = await favoritesRepo.getFavoriteIds();
      emit(FavoritesLoaded(favoriteIds: favoriteIds));
    } catch (e) {
      emit(FavoritesError(e.toString()));
    }
  }

  Future<void> toggleFavorite(String productId) async {
    final currentState = state;
    if (currentState is FavoritesLoaded) {
      try {
        final isFavorite = currentState.favoriteIds.contains(productId);
        if (isFavorite) {
          await favoritesRepo.removeFromFavorites(productId);
        } else {
          await favoritesRepo.addToFavorites(productId);
        }
        await loadFavorites();
      } catch (e) {
        emit(FavoritesError(e.toString()));
      }
    }
  }

  bool isFavorite(String productId) {
    final currentState = state;
    if (currentState is FavoritesLoaded) {
      return currentState.favoriteIds.contains(productId);
    }
    return false;
  }
}
