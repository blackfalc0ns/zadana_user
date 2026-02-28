import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';
import '../../data/mock/favorite_mock_data.dart';
import 'favorite_state.dart';

// Cubit
class FavoriteCubit extends Cubit<FavoriteState> {
  FavoriteCubit() : super(FavoriteState.initial()) {
    // Auto-load favorites when cubit is created
    loadFavorites();
  }

  // API Integration Points
  // TODO: Replace these with actual API calls
  Future<List<ProductItemModel>> _fetchFavoritesFromApi() async {
    // Simulate API delay
    await Future.delayed(const Duration(seconds: 1));

    try {
      // This would be your actual API call
      // return await apiService.getFavorites();

      // For now, use mock data
      return FavoriteMockData.getFavoriteItems();
    } catch (e) {
      throw Exception('Failed to fetch favorites: $e');
    }
  }

  Future<void> _removeFavoriteFromApi(String productId) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      // This would be your actual API call
      // await apiService.removeFavorite(productId);

      // For now, just simulate success
      if (productId.isEmpty) {
        throw Exception('Invalid product ID');
      }
    } catch (e) {
      throw Exception('Failed to remove favorite: $e');
    }
  }

  Future<void> _toggleFavoriteFromApi(String productId) async {
    // Simulate API delay
    await Future.delayed(const Duration(milliseconds: 500));

    try {
      // This would be your actual API call
      // await apiService.toggleFavorite(productId);

      // For now, just simulate success
      if (productId.isEmpty) {
        throw Exception('Invalid product ID');
      }
    } catch (e) {
      throw Exception('Failed to toggle favorite: $e');
    }
  }

  // Public Methods
  Future<void> loadFavorites() async {
    emit(const FavoriteState.loading());

    try {
      final items = await _fetchFavoritesFromApi();
      _sortItems(items, 'rating');

      if (items.isEmpty) {
        emit(const FavoriteState.empty());
      } else {
        emit(FavoriteState.loaded(items, 'rating'));
      }
    } catch (e) {
      emit(FavoriteState.error(e.toString()));
    }
  }

  Future<void> refreshFavorites() async {
    await loadFavorites();
  }

  void changeSort(String sortOption) {
    state.when(
      loaded: (items, currentSortOption) {
        final sortedItems = List<ProductItemModel>.from(items);
        _sortItems(sortedItems, sortOption);
        emit(FavoriteState.loaded(sortedItems, sortOption));
      },
      initial: () {},
      loading: () {},
      empty: () {},
      error: (message) {},
      success: (message) {},
    );
  }

  Future<void> removeFavorite(String productId) async {
    try {
      await _removeFavoriteFromApi(productId);

      state.when(
        loaded: (items, sortOption) {
          final updatedItems = List<ProductItemModel>.from(items)
            ..removeWhere((item) => item.id == productId);

          if (updatedItems.isEmpty) {
            emit(const FavoriteState.empty());
          } else {
            emit(FavoriteState.loaded(updatedItems, sortOption));
          }
        },
        initial: () {},
        loading: () {},
        empty: () {},
        error: (message) {},
        success: (message) {},
      );

      emit(const FavoriteState.success('Item removed from favorites'));
    } catch (e) {
      emit(FavoriteState.error(e.toString()));
    }
  }

  Future<void> toggleFavorite(String productId) async {
    try {
      await _toggleFavoriteFromApi(productId);

      state.when(
        loaded: (items, sortOption) {
          final updatedItems = List<ProductItemModel>.from(items);
          final itemIndex = updatedItems.indexWhere(
            (item) => item.id == productId,
          );

          if (itemIndex != -1) {
            // Create a new item with toggled favorite status
            final currentItem = updatedItems[itemIndex];
            final toggledItem = ProductItemModel(
              id: currentItem.id,
              name: currentItem.name,
              price: currentItem.price,
              unit: currentItem.unit,
              imageUrl: currentItem.imageUrl,
              isAssetImage: currentItem.isAssetImage,
              isFavorite: !currentItem.isFavorite,
              discountPercent: currentItem.discountPercent,
              vendorId: currentItem.vendorId,
              vendorName: currentItem.vendorName,
              rating: currentItem.rating,
              reviewCount: currentItem.reviewCount,
              isAvailable: currentItem.isAvailable,
            );

            if (!toggledItem.isFavorite) {
              updatedItems.removeAt(itemIndex);
            } else {
              updatedItems[itemIndex] = toggledItem;
            }

            if (updatedItems.isEmpty) {
              emit(const FavoriteState.empty());
            } else {
              emit(FavoriteState.loaded(updatedItems, sortOption));
            }
          }
        },
        initial: () {},
        loading: () {},
        empty: () {},
        error: (message) {},
        success: (message) {},
      );
    } catch (e) {
      emit(FavoriteState.error(e.toString()));
    }
  }

  void _sortItems(List<ProductItemModel> items, String sortOption) {
    switch (sortOption) {
      case 'rating':
        items.sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));
        break;
      case 'price_low':
        items.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_high':
        items.sort((a, b) => b.price.compareTo(a.price));
        break;
    }
  }
}
