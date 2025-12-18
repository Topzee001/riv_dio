import 'package:dio/dio.dart';
import 'package:int_prep/core/error/exceptions.dart';
import 'package:int_prep/feature/users/data/model/user_model.dart';

class UserRemoteDatasource {
  final Dio dio;

  UserRemoteDatasource(this.dio);

  Future<List<UserModel>> getUsers() async {
    // try {
    final response = await dio.get('/users');
    if (response.statusCode == 200) {
      return (response.data['users'] as List)
          .map((json) => UserModel.fromJson(json))
          .toList();
    } else {
      throw ServerException();
    }
    // } on DioException catch (dioError) {
    //   String message;
    //   switch (dioError.type) {
    //     case DioExceptionType.connectionTimeout:
    //     case DioExceptionType.sendTimeout:
    //       message = '';
    //       break;
    //     default:
    //       message = 'somethinf went wrong';
    //   }

    //   debugPrint('dio Error: $message');
    // } catch (e) {
    //   debugPrint('$e');
    // }
  }
}
