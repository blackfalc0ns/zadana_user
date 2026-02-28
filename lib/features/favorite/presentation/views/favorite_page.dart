
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multivendorsapp/features/favorite/presentation/cubit/favorite_state.dart';
import '../cubit/favorite_cubit.dart';
import '../widgets/favorite_app_bar.dart';
import '../widgets/favorite_loading_widget.dart';
import '../widgets/favorite_content_widget.dart';
import '../widgets/favorite_empty_state.dart';
import '../widgets/favorite_error_widget.dart';
import '../widgets/favorite_success_widget.dart';

class FavoritePage extends StatelessWidget {
  const FavoritePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FavoriteCubit(),
      child: const CubitFavoriteView(),
    );
  }
}

class CubitFavoriteView extends StatelessWidget {
  const CubitFavoriteView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(kToolbarHeight),
        child: FavoriteAppBar(
          onSortSelected: (sortOption) {
            context.read<FavoriteCubit>().changeSort(sortOption);
          },
        ),
      ),
      body: BlocBuilder<FavoriteCubit, FavoriteState>(
        builder: (context, state) {
          return _buildBody(context, state);
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, FavoriteState state) {
    return state.when(
      loaded: (items, sortOption) {
        return FavoriteContentWidget(
          favoriteItems: items,
          onFavoriteToggle: (productId) {
            context.read<FavoriteCubit>().toggleFavorite(productId);
          },
          onTap: (product) {
            // Navigate to product details
          },
        );
      },
      initial: () => const FavoriteLoadingWidget(),
      loading: () => const FavoriteLoadingWidget(),
      empty: () => const FavoriteEmptyState(),
      error: (message) => FavoriteErrorWidget(
        errorMessage: message,
        onRetry: () {
          context.read<FavoriteCubit>().refreshFavorites();
        },
      ),
      success: (message) => FavoriteSuccessWidget(
        message: message,
        onAction: () {
          context.read<FavoriteCubit>().refreshFavorites();
        },
      ),
    );
  }
}
