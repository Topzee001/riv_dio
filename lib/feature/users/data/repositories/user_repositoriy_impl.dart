import 'package:int_prep/core/error/exceptions.dart';
import 'package:int_prep/core/error/failures.dart';
import 'package:int_prep/feature/users/data/datasources/user_remote_datasource.dart';
import 'package:int_prep/feature/users/domain/repositories/user_repository.dart';
import 'package:int_prep/user/models/models.user.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource remote;
  UserRepositoryImpl(this.remote);

  @override
  Future<List<User>> getUsers() async {
    try {
      return await remote.getUsers();
    } on ServerException {
      throw ServerFailure('Server Error occured');
    }
  }
}
