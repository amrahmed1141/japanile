abstract class FavoritesRepo {
  Future<List<String>> getFavoriteIds();
  Future<void> addToFavorites(String productId);
  Future<void> removeFromFavorites(String productId);
  Future<bool> isFavorite(String productId);
}
