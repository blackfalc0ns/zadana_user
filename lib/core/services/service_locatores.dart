import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/api_service.dart';
import '../network/dio_client.dart';
import '../network/app_state_service.dart';
import '../services/token_storage_service.dart';

final sl = GetIt.instance;

Future<void> init() async {
  //! External
  final sharedPreferences = await SharedPreferences.getInstance();
  sl.registerLazySingleton(() => sharedPreferences);

  //! Core Services
  sl.registerLazySingleton(() => TokenStorageService(sl()));
  sl.registerLazySingleton(() => AppStateService(sl()));
  sl.registerLazySingleton(() => ApiService());

  // Initialize DioClient with Auth Interceptor
  DioClient.instance.initializeAuth(sl<TokenStorageService>());

  //! Features - Auth
  // Repository
  // sl.registerLazySingleton<AuthRepository>(() => AuthRepositoryImpl(sl()));

  // Doctor Repository
  // sl.registerLazySingleton<DoctorAuthRepository>(
  //   () => DoctorAuthRepositoryImpl(sl()),
  // );
  // sl.registerLazySingleton<DoctorHomeRepository>(
  //   () => DoctorHomeRepositoryImpl(sl()),
  // );

  // Bloc
  // sl.registerFactory(() => AuthCubit(authRepository: sl(), tokenStorage: sl()));
  
}
