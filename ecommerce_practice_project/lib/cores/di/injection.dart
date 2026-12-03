import 'package:ecommerce_practice_project/cores/network/dio_client.dart';
import 'package:ecommerce_practice_project/features/products/data/dataSource/product_remote_data_source.dart';
import 'package:ecommerce_practice_project/features/products/domain/repository/product_impl_repository.dart';
import 'package:ecommerce_practice_project/features/products/presentation/Cubit/product_cubit.dart';
import 'package:get_it/get_it.dart';
import '../../features/products/domain/repository/prouct_repository.dart';

final getIt = GetIt.instance;

Future<void> setupDependencies() async {
  getIt.registerLazySingleton<DioClient>(() => DioClient());

  getIt.registerLazySingleton<ProductRemoteDataSource>(
    () => ProductRemoteDataSource(getIt<DioClient>().dio),
  );

  getIt.registerLazySingleton<ProuctRepository>(
    () => ProductImplRepository(getIt<ProductRemoteDataSource>()),
  );

  getIt.registerCachedFactory<ProductCubit>(
    () => ProductCubit(getIt<ProuctRepository>()),
  );
}
