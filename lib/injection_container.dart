import 'package:get_it/get_it.dart';

import 'core/network/connectivity_info.dart';
import 'core/network/network_service.dart';
import 'core/storage/storage_hive.dart';
import 'providers/app_provider.dart';

final getIt = GetIt.instance;

setupLocator() async {
  getIt.registerSingleton(StorageHive());
  await getIt<StorageHive>().init();

  getIt.registerSingleton(ConnectivityInfo());
  getIt<ConnectivityInfo>().init();

  getIt.registerSingleton(NetworkService(getIt<ConnectivityInfo>()));

  getIt<AppProvider>().init(getIt<StorageHive>(), getIt<NetworkService>());

  //posts
  // getIt.registerLazySingleton<PostsRemoteDataSource>(
  //   () => PostsRemoteDataSourceImpl(),
  // );
  // getIt.registerLazySingleton<PostsRepository>(
  //   () => PostsRepositoryImpl(getIt<PostsRemoteDataSource>()),
  // );
  // getIt.registerLazySingleton(() => GetPostsUseCase(getIt<PostsRepository>()));
}
