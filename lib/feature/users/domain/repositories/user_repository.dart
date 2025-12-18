import 'package:int_prep/feature/users/domain/entities/user.dart';

abstract class UserRepository {
  Future<List<User>> getUsers();
}

// abstract class UserRepository {
//   Future<Either<Failure, List<User>>> getUsers();
// }
