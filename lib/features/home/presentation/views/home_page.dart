import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:iconsax/iconsax.dart';
import 'package:multivendorsapp/core/utils/theme/app_colors.dart';
import 'package:multivendorsapp/l10n/app_localizations.dart';
import '../../data/mock/home_mock_data.dart';
import '../../../shared/data/model/product_item_model.dart';
import '../cubits/home_cubit.dart';
import '../widgets/home_app_bar.dart';
import '../widgets/home_banner.dart';
import '../widgets/home_categories.dart';
import '../widgets/home_loading_widget.dart';
import '../widgets/home_product_section.dart';
import '../widgets/home_search_bar.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _categoryIndex = 0;
  late List<ProductSection> _sections;

  @override
  void initState() {
    super.initState();
    _sections = getHomeProductSections();
  }

  void _onFavoriteToggle(String productId) {
    setState(() {
      for (final section in _sections) {
        for (final product in section.products) {
          if (product.id == productId) {
            product.isFavorite = !product.isFavorite;
          }
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(),
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          if (state is HomeLoading) {
            return Scaffold(
              body: const HomeLoadingWidget(),
            );
          }
          
          if (state is HomeError) {
            return Scaffold(
              body: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Iconsax.warning_2,
                      size: 64,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Something went wrong',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      state.message,
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () {
                        context.read<HomeCubit>().refreshHomeData();
                      },
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );
          }
          
          return _buildHomeContent();
        },
      ),
    );
  }

  Widget _buildHomeContent() {
    return Scaffold(
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            elevation: 0,
            expandedHeight: 0,
            flexibleSpace: const HomeAppBar(),
          ),
          // Sliver padding for content
          SliverList(
            delegate: SliverChildListDelegate([
              const SizedBox(height: 20),
              // Promo banner
              HomeBanner(),
              const SizedBox(height: 16),
              // Search bar
              const HomeSearchBar(),
              const SizedBox(height: 16),
              // Categories
              HomeCategories(
                selectedIndex: _categoryIndex,
                onSelected: (i) => setState(() => _categoryIndex = i),
                primaryOrange: AppColors.primary,
              ),
              const SizedBox(height: 20),
              // Product sections
              ..._sections.map(
                (section) => HomeProductSection(
                  section: section,
                  primaryOrange: AppColors.primary,
                  onFavoriteToggle: _onFavoriteToggle,
                ),
              ),
              const SizedBox(height: 8),
            ]),
          ),
        ],
      ),
    );
  }
}
