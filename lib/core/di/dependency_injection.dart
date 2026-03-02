part of 'init_dependencies.dart';

final GetIt getIt = GetIt.instance;

void setupDependencies() {
  _registerServices();
  _registerDataSources();
  _registerRepositories();
  _registerUseCases();
  _registerBlocsAndCubits();
}

void _registerServices() {
  getIt.registerLazySingleton<ApiService>(
    () => ApiService(),
    dispose: (instance) => instance.dispose(),
  );
}

void _registerDataSources() {
  getIt.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSourceImpl(getIt()),
  );
}

void _registerRepositories() {
  getIt.registerSingleton<CartRepository>(
    CartRepositoryImpl(),
    dispose: (instance) => instance.dispose(),
  );

  getIt.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(getIt()),
  );
}

void _registerUseCases() {
  // Add Here the use cases of the app
}

void _registerBlocsAndCubits() {
  getIt.registerFactory<BaseCubit>(() => BaseCubit());
  getIt.registerFactory<CartBloc>(() => CartBloc(cartRepository: getIt()));

  getIt.registerFactory<ProductsCubit>(
    () => ProductsCubit(getIt()),
  );

  getIt.registerFactory<ProductDetailsCubit>(
    () => ProductDetailsCubit(getIt()),
  );

  getIt.registerFactory<AddProductCubit>(
    () => AddProductCubit(getIt()),
  );
}
