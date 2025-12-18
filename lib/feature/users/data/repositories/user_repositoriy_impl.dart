import 'package:int_prep/core/error/exceptions.dart';
import 'package:int_prep/core/error/failures.dart';
import 'package:int_prep/feature/users/data/datasources/user_remote_datasource.dart';
import 'package:int_prep/feature/users/domain/entities/user.dart';
import 'package:int_prep/feature/users/domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserRemoteDatasource remote;
  UserRepositoryImpl(this.remote);

  @override
  Future<List<User>> getUsers() async {
    // This now correctly refers to the domain User
    try {
      // remote.getUsers() will return a Future<List<UserModel>>
      // We need to map it to a List<User> (domain entity)
      final userModels = await remote.getUsers();
      return userModels
          .map(
            (model) =>
                User(id: model.id, firstName: model.name, email: model.email),
          )
          .toList();
    } on ServerException {
      throw ServerFailure('Server Error occured');
    }
  }
}
