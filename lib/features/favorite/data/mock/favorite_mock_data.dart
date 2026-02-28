import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';


class FavoriteMockData {
  static List<ProductItemModel> getFavoriteItems() {
    return [
      ProductItemModel(
        id: 'fav_1',
        name: 'Organic Tomatoes',
        price: 4.99,
        unit: 'kg',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 29,
        vendorId: 'vendor_1',
        vendorName: 'Fresh Farm',
        rating: 4.5,
        reviewCount: 128,
        isAvailable: true,
      ),
      ProductItemModel(
        id: 'fav_2',
        name: 'Fresh Salmon',
        price: 12.99,
        unit: 'kg',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 19,
        vendorId: 'vendor_2',
        vendorName: 'Seafood Market',
        rating: 4.8,
        reviewCount: 89,
        isAvailable: true,
      ),
      ProductItemModel(
        id: 'fav_3',
        name: 'Greek Yogurt',
        price: 3.49,
        unit: 'piece',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 30,
        vendorId: 'vendor_3',
        vendorName: 'Dairy Fresh',
        rating: 4.2,
        reviewCount: 56,
        isAvailable: true,
      ),
      ProductItemModel(
        id: 'fav_4',
        name: 'Avocados',
        price: 8.99,
        unit: 'kg',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 18,
        vendorId: 'vendor_1',
        vendorName: 'Fresh Farm',
        rating: 4.6,
        reviewCount: 203,
        isAvailable: true,
      ),
      ProductItemModel(
        id: 'fav_5',
        name: 'Whole Grain Bread',
        price: 2.99,
        unit: 'piece',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 25,
        vendorId: 'vendor_4',
        vendorName: 'Bakery House',
        rating: 4.3,
        reviewCount: 167,
        isAvailable: true,
      ),
      ProductItemModel(
        id: 'fav_6',
        name: 'Free-Range Eggs',
        price: 5.99,
        unit: 'dozen',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 25,
        vendorId: 'vendor_5',
        vendorName: 'Happy Chickens',
        rating: 4.7,
        reviewCount: 145,
        isAvailable: true,
      ),
      ProductItemModel(
        id: 'fav_7',
        name: 'Honey - Organic',
        price: 9.99,
        unit: 'jar',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 23,
        vendorId: 'vendor_6',
        vendorName: 'Bee Farm',
        rating: 4.9,
        reviewCount: 78,
        isAvailable: false, // Out of stock
      ),
      ProductItemModel(
        id: 'fav_8',
        name: 'Olive Oil - Extra Virgin',
        price: 15.99,
        unit: 'bottle',
        imageUrl: 'https://avatars.mds.yandex.net/i?id=1440edb526e50869d88d301bd107e70ae33e5a7d-5350948-images-thumbs&n=13',
        isFavorite: true,
        discountPercent: 20,
        vendorId: 'vendor_7',
        vendorName: 'Mediterranean Imports',
        rating: 4.8,
        reviewCount: 234,
        isAvailable: true,
      ),
    ];
  }

  static ProductItemModel? getFavoriteItemById(String id) {
    try {
      return getFavoriteItems().firstWhere((item) => item.id == id);
    } catch (e) {
      return null;
    }
  }

  static List<ProductItemModel> getFavoriteItemsByVendor(String vendorId) {
    return getFavoriteItems().where((item) => item.vendorId == vendorId).toList();
  }

  static List<ProductItemModel> getAvailableFavorites() {
    return getFavoriteItems().where((item) => item.isAvailable).toList();
  }

  static List<ProductItemModel> getFavoritesSortedByPrice({bool ascending = false}) {
    final items = List<ProductItemModel>.from(getFavoriteItems());
    if (ascending) {
      items.sort((a, b) => a.price.compareTo(b.price));
    } else {
      items.sort((a, b) => b.price.compareTo(a.price));
    }
    return items;
  }

  static List<ProductItemModel> getFavoritesSortedByRating() {
    final items = List<ProductItemModel>.from(getFavoriteItems());
    items.sort((a, b) => (b.rating ?? 0).compareTo(a.rating ?? 0));
    return items;
  }
}
