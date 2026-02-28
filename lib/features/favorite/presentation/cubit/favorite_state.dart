import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:multivendorsapp/features/shared/data/model/product_item_model.dart';

part 'favorite_state.freezed.dart';

// States
@freezed
class FavoriteState with _$FavoriteState {
  const factory FavoriteState.initial() = _Initial;
  const factory FavoriteState.loading() = _Loading;
  const factory FavoriteState.loaded(List<ProductItemModel> items, String sortOption) = _Loaded;
  const factory FavoriteState.empty() = _Empty;
  const factory FavoriteState.error(String message) = _Error;
  const factory FavoriteState.success(String message) = _Success;
}
