import 'package:ecommerce_project/core/network/end_points.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';

class DioHelper {

  static Dio? dio;

  static initDio() {
    dio ??= Dio(
        BaseOptions(
          receiveDataWhenStatusError: true,
          baseUrl: AppEndPoints.baseUrl,
        )
    );
    dio!.interceptors.add(PrettyDioLogger());
  }

  static Future<Response> getRequest({required String endPoint}) async {
    try {
      Response response = await dio!.get(endPoint);
      return response;
    } catch (e) {
      rethrow;
    }
  }

  static Future<Response> postRequest({required String endPoint, required Map<String, dynamic>data}) async {
    try {
      Response response = await dio!.post(endPoint, data: data);
      return response;
    } catch (e) {
      rethrow;
    }
  }
}
