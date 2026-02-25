import 'package:dio/dio.dart';
import 'package:e_commercy/core/networking/api_end_point.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {
  final Dio dio;

  DioHelper(this.dio) {
  
    dio.options.baseUrl = ApiEndPoint.baseUrl;
    dio.options.receiveDataWhenStatusError = true;
    dio.interceptors.add(PrettyDioLogger());
  }

  Future<dynamic> getRequest({
    required String endPoint,
    Map<String, dynamic>? query, 
  }) async {
    try {
      Response response = await dio.get(endPoint, queryParameters: query);
      return response.data;
    } catch (e) {
     
      rethrow;
    }
  }

  Future<dynamic> postRequest({
    required String endPoint,
    required Map<String, dynamic> data,
  }) async {
    try {
      Response response = await dio.post(endPoint, data: data);
      return response.data;
    } catch (e) {
   
      rethrow;
    }
  }
}