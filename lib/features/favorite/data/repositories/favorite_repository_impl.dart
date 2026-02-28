import 'package:multivendorsapp/core/error/failures.dart';
import 'package:multivendorsapp/core/error/api_exception.dart';

import 'package:multivendorsapp/features/favorite/data/repositories/favorite_repository.dart';
import 'package:multivendorsapp/features/favorite/data/datasources/favorite_remote_data_source.dart';
import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';

class FavoriteRepositoryImpl implements FavoriteRepository {
  final FavoriteRemoteDataSource _dataSource;

  FavoriteRepositoryImpl({required FavoriteRemoteDataSource dataSource})
      : _dataSource = dataSource;
  
  @override
  Future<List<ProductItemModel>> getFavorites() async {
    try {
      final productModels = await _dataSource.fetchFavorites();
      return productModels;
    } on ApiException catch (e) {
      // Error is extracted and converted to Failure here
      throw ServerFailure(
        message: e.message,
        messageAr: e.messageAr ?? e.message,
      );
    } catch (e) {
      throw ServerFailure(
        message: 'Unknown error: $e',
        messageAr: 'خطأ غير معروف: $e',
      );
    }
  }

  @override
  Future<void> removeFavorite(String productId) async {
    try {
      await _dataSource.removeFavorite(productId);
    } on ApiException catch (e) {
      // Error is extracted and converted to Failure here
      throw ServerFailure(
        message: e.message,
        messageAr: e.messageAr ?? e.message,
      );
    } catch (e) {
      throw ServerFailure(
        message: 'Failed to remove favorite: $e',
        messageAr: 'فشل في إزالة المفضلة: $e',
      );
    }
  }

  @override
  Future<void> toggleFavorite(String productId) async {
    try {
      await _dataSource.toggleFavorite(productId);
    } on ApiException catch (e) {
      // Error is extracted and converted to Failure here
      throw ServerFailure(
        message: e.message,
        messageAr: e.messageAr ?? e.message,
      );
    } catch (e) {
      throw ServerFailure(
        message: 'Failed to toggle favorite: $e',
        messageAr: 'فشل في تبديل المفضلة: $e',
      );
    }
  }
}
