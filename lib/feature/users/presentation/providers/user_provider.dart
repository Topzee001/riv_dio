import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:int_prep/core/network/dio_client.dart';
import 'package:int_prep/feature/users/application/usecases/get_users.dart';
import 'package:int_prep/feature/users/data/datasources/user_remote_datasource.dart';
import 'package:int_prep/feature/users/data/repositories/user_repositoriy_impl.dart';
import '../../domain/entities/user.dart';
// import '../../domain/usecases/get_users.dart';

final usersProvider = FutureProvider<List<User>>((ref) async {
  final getUsers = ref.watch(getUsersProvider);
  return await getUsers();
});

final getUsersProvider = Provider<GetUsers>((ref) {
  return GetUsers(
    ref.watch(userRepositoryProvider),
  );
});

final userRepositoryProvider = Provider((ref) {
  return ref.watch(userRepositoryImplProvider);
});

final userRepositoryImplProvider = Provider((ref) {
  return UserRepositoryImpl(
    ref.watch(remoteDataSourceProvider),
  );
});

final remoteDataSourceProvider = Provider((ref) {
  return UserRemoteDatasource(
    ref.watch(dioClientProvider).dio,
  );
});

final dioClientProvider = Provider((ref) => DioClient());
