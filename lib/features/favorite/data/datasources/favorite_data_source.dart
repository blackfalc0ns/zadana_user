import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';

abstract class FavoriteDataSource {
  Future<List<ProductItemModel>> getFavorites();
  Future<void> removeFavorite(String productId);
  Future<void> toggleFavorite(String productId);
  Future<List<ProductItemModel>> getFavoritesByVendor(String vendorId);
  Future<List<ProductItemModel>> getAvailableFavorites();
  Future<List<ProductItemModel>> getFavoritesSortedByPrice({bool ascending = false});
  Future<List<ProductItemModel>> getFavoritesSortedByRating();
  Future<ProductItemModel?> getFavoriteItemById(String id);
}
