import 'package:get_it/get_it.dart';
import '../../features/feed/data/datasources/feed_remote_datasource.dart';
import '../../features/feed/data/repositories/feed_repository_impl.dart';
import '../../features/feed/domain/repositories/feed_repository.dart';
import '../../features/feed/domain/usecases/fetch_feeds_usecase.dart';
import '../../features/feed/presentation/bloc/feed_bloc.dart';
import '../network/network_service.dart';

final getIt = GetIt.instance;

Future<void> initializeDependencies() async {
  // Core - Network
  getIt.registerLazySingleton<NetworkService>(
        () => NetworkService(),
  );

  // Data Sources
  getIt.registerLazySingleton<FeedRemoteDataSource>(
        () => FeedRemoteDataSourceImpl(getIt()),
  );

  // Repositories
  getIt.registerLazySingleton<FeedRepository>(
        () => FeedRepositoryImpl(getIt()),
  );

  // Use Cases
  getIt.registerLazySingleton<FetchFeedsUseCase>(
        () => FetchFeedsUseCase(getIt()),
  );

  // Bloc - Factory (new instance each time)
  getIt.registerFactory<FeedBloc>(
        () => FeedBloc(getIt()),
  );
}