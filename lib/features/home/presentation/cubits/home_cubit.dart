import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:multivendorsapp/features/home/data/mock/home_mock_data.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(const HomeInitial()) {
    loadHomeData();
  }

  Future<void> loadHomeData() async {
    emit(const HomeLoading());
    
    try {
      // Simulate API delay
      await Future.delayed(const Duration(seconds: 2));
      
      // Load mock data
      getHomeProductSections();
      
      emit(const HomeLoaded());
    } catch (e) {
      emit(HomeError(e.toString()));
    }
  }

  Future<void> refreshHomeData() async {
    await loadHomeData();
  }
}