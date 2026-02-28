part of 'home_cubit.dart';

abstract class HomeState {
  const HomeState();
  
  @override
  bool operator ==(Object other) => false;
  
  @override
  int get hashCode => super.hashCode;
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  const HomeLoaded();
}

class HomeError extends HomeState {
  final String message;
  
  const HomeError(this.message);
  
  @override
  bool operator ==(Object other) {
    return other is HomeError && other.message == message;
  }
  
  @override
  int get hashCode => message.hashCode;
}