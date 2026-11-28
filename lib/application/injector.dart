

// import '../features/tables/domain/use_cases/tables_use_cases_export.dart';

// final sl = GetIt.instance;

// Future<void> initInjector() async {
//   final sharedPreferences = await SharedPreferences.getInstance();

//   sl.registerLazySingleton<SharedPreferences>(() => sharedPreferences);
//   sl.registerLazySingleton<Dio>(() => Dio());
//   sl.registerLazySingleton<AuthTokenStorage>(
//     () => AuthTokenStorage(preferences: sl<SharedPreferences>()),
//   );
//   // ** Data Sources **
//   /// AUTHENTICATION
//   sl.registerLazySingleton<AuthLocalDataSource>(
//     () => AuthLocalDataSourceImpl(tokenStorage: sl<AuthTokenStorage>()),
//   );

//   sl.registerLazySingleton<AuthRemoteDataSource>(
//     () => AuthRemoteDataSourceImpl(client: sl<Dio>()),
//   );

//   /// PRODUCTS
//   sl.registerLazySingleton<ProductsRemoteDataSource>(
//     () => ProductsRemoteDataSourceImpl(
//       client: sl<Dio>(),
//       tokenStorage: sl<AuthTokenStorage>(),
//     ),
//   );

//   /// TABLES
//   sl.registerLazySingleton<TablesRemoteDataSource>(
//     () => TablesRemoteDataSourceImpl(
//       client: sl<Dio>(),
//       tokenStorage: sl<AuthTokenStorage>(),
//     ),
//   );

//   // ** Repositories **
//   /// AUTHENTICATION
//   sl.registerLazySingleton<AuthRepository>(
//     () => AuthRepositoryImpl(
//       remoteDataSource: sl<AuthRemoteDataSource>(),
//       localDataSource: sl<AuthLocalDataSource>(),
//     ),
//   );

//   /// PRODUCTS
//   sl.registerLazySingleton<ProductsRepository>(
//     () => ProductsRepositoryImpl(
//       remoteDataSource: sl<ProductsRemoteDataSource>(),
//     ),
//   );

//   /// TABLES
//   sl.registerLazySingleton<TablesRepository>(
//     () => TablesRepositoryImpl(remoteDataSource: sl<TablesRemoteDataSource>()),
//   );

//   // ** Use Cases **
//   /// AUTHENTICATION
//   sl.registerLazySingleton<LoginUseCase>(
//     () => LoginUseCase(repository: sl<AuthRepository>()),
//   );

//   /// PRODUCTS
//   sl.registerLazySingleton<AddProductUseCase>(
//     () => AddProductUseCase(productsRepository: sl<ProductsRepository>()),
//   );

//   sl.registerLazySingleton<GetProductsUseCase>(
//     () => GetProductsUseCase(productsRepository: sl<ProductsRepository>()),
//   );

//   sl.registerLazySingleton<GetProductCategoriesUseCase>(
//     () => GetProductCategoriesUseCase(
//       productsRepository: sl<ProductsRepository>(),
//     ),
//   );

//   sl.registerLazySingleton<UpdateProductUseCase>(
//     () => UpdateProductUseCase(productsRepository: sl<ProductsRepository>()),
//   );

//   sl.registerLazySingleton<DeleteProductUseCase>(
//     () => DeleteProductUseCase(productsRepository: sl<ProductsRepository>()),
//   );

//   /// TABLES
//   sl.registerLazySingleton<GetDiningAreasUseCase>(
//     () => GetDiningAreasUseCase(tablesRepository: sl<TablesRepository>()),
//   );

//   sl.registerLazySingleton<AddTableUseCase>(
//     () => AddTableUseCase(tablesRepository: sl<TablesRepository>()),
//   );

//   sl.registerLazySingleton<UpdateTableUseCase>(
//     () => UpdateTableUseCase(tablesRepository: sl<TablesRepository>()),
//   );

//   sl.registerLazySingleton<DeleteTableUseCase>(
//     () => DeleteTableUseCase(tablesRepository: sl<TablesRepository>()),
//   );

//   sl.registerLazySingleton<AddDiningAreaUseCase>(
//     () => AddDiningAreaUseCase(tablesRepository: sl<TablesRepository>()),
//   );

//   sl.registerLazySingleton<UpdateDiningAreaUseCase>(
//     () => UpdateDiningAreaUseCase(tablesRepository: sl<TablesRepository>()),
//   );

//   sl.registerLazySingleton<DeleteDiningAreaUseCase>(
//     () => DeleteDiningAreaUseCase(tablesRepository: sl<TablesRepository>()),
//   );

//   // ** Cubits **
//   /// AUTHENTICATION
//   sl.registerFactory<LoginCubit>(
//     () => LoginCubit(loginUseCase: sl<LoginUseCase>()),
//   );

//   // ** BLoCs **
//   /// PRODUCTS
//   sl.registerFactory<ProductsBloc>(
//     () => ProductsBloc(
//       addProductUseCase: sl(),
//       getProductsUseCase: sl(),
//       getProductCategoriesUseCase: sl(),
//       updateProductUseCase: sl(),
//       deleteProductUseCase: sl(),
//     ),
//   );

//   /// TABLES
//   sl.registerFactory<TablesBloc>(
//     () => TablesBloc(
//       getDiningAreasUseCase: sl(),
//       addTableUseCase: sl(),
//       updateTableUseCase: sl(),
//       deleteTableUseCase: sl(),
//       addDiningAreaUseCase: sl(),
//       updateDiningAreaUseCase: sl(),
//       deleteDiningAreaUseCase: sl(),
//     ),
//   );
// }
