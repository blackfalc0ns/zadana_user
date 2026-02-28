import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';

abstract class FavoriteRepository {
  Future<List<ProductItemModel>> getFavorites();
  Future<void> removeFavorite(String productId);
  Future<void> toggleFavorite(String productId);
}
