import 'package:dio/dio.dart';


class DioClient {
  final dio = Dio(
    BaseOptions(
      baseUrl: 'https://jsonplaceholder.typicode.com',
      connectTimeout: Duration(seconds: 10),
      receiveTimeout: Duration(seconds: 10),
    ),
  );

  DioClient() {
    dio.interceptors.add(LogInterceptor(requestBody: true, responseBody: true));
    // dio.interceptors.add(
    //   InterceptorsWrapper(
    //     onRequest: (options, handler) {
    //       return handler.resolve(
    //         Response(requestOptions: options, data: 'fake data'),
    //       );
    //     },
    //   ),
    // );
    // final response = await dio.get('/post');
    // debugPrint(response.data);
  }
}
