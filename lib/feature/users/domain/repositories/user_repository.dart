import 'package:int_prep/user/models/models.user.dart';

abstract class UserRepository {
  Future<List<User>> getUsers();
}

// abstract class UserRepository {
//   Future<Either<Failure, List<User>>> getUsers();
// }
