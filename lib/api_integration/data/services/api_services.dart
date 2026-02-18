import 'package:dio/dio.dart';
import 'package:first_app/api_integration/data/models/response_model.dart';
import 'package:first_app/api_integration/data/provider/api_provider.dart';

class ApiServices {
  final ApiProvider _apiProvider=  ApiProvider();

  //generic method to handle api calls
  Future<ApiResponse<T>> handleApiCall<T>(Future<Response> Function() apiCall,
      T Function(dynamic) fromJson, ) async{
    try{
      final response = await apiCall();
      if(response.statusCode==200|| response.statusCode == 201){
        final data = fromJson(response.data);
        return ApiResponse.success(data);
      }else{
        return ApiResponse.error('request failed with status: ${response.statusCode}');
      }
    }on DioException catch(e){
      return ApiResponse.error(
        e.message ?? "network error occured",
        statusCode: e.response?.statusCode
      );
    }catch(e){
      return ApiResponse.error("Unexpected error: $e");
    }
  }

  //generic method to handle list api call
  Future<ApiResponse<List<T>>> handleListApiCall<T>(
      Future<Response> Function() apiCall,
      T Function(dynamic) fromJson, ) async{
    try{
      final response = await apiCall();
      if(response.statusCode==200|| response.statusCode == 201){
        final List<dynamic> jsonList = response.data;
        final List<T> dataList =jsonList.map((json) => fromJson(json as Map<String, dynamic>)).toList();
        // final data = fromJson(response.data);
        return ApiResponse.success(dataList);
      }else{
        return ApiResponse.error('request failed with status: ${response.statusCode}');
      }
    }on DioException catch(e){
      return ApiResponse.error(
        e.message ?? "network error occur red",
        statusCode: e.response?.statusCode
      );
    }catch(e){
      return ApiResponse.error("Unexpected error: $e");
    }
  }

  //specific Get method

  Future<ApiResponse<T>> get<T>(
    String endPoint,
    T Function(dynamic) fromJson,{
    Map<String, double>? queryParameters,
    CancelToken? cancelToken,
  }) async{
    return handleApiCall<T>(
        () => _apiProvider.get(
          endPoint,
          queryParameters: queryParameters,
          cancelToken:cancelToken
        ),
      fromJson,
    );
  }


  Future<ApiResponse<List<T>>> getList<T>(
    String endPoint,
    T Function(dynamic) fromJson,{
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async{
    return handleListApiCall<T>(
        () => _apiProvider.get(
          endPoint,
          queryParameters: queryParameters,
          cancelToken:cancelToken
        ),
      fromJson,
    );
  }


  Future<ApiResponse<T>> post<T>(
    String endPoint,
    T Function(dynamic) fromJson,{
      dynamic data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async{
    return handleApiCall<T>(
        () => _apiProvider.post(
          endPoint,
          data: data,
          queryParameters: queryParameters,
          cancelToken:cancelToken
        ),
      fromJson,
    );
  }

  Future<ApiResponse<T>> put<T>(
    String endPoint,
    T Function(dynamic) fromJson,{
      dynamic data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async{
    return handleApiCall<T>(
        () => _apiProvider.put(
          endPoint,
          data: data,
          queryParameters: queryParameters,
          cancelToken:cancelToken
        ),
      fromJson,
    );
  }

  Future<ApiResponse<T>> delete<T>(
    String endPoint,
    T Function(dynamic) fromJson,{
      dynamic data,
    Map<String, dynamic>? queryParameters,
    CancelToken? cancelToken,
  }) async{
    return handleApiCall<T>(
        () => _apiProvider.delete(
          endPoint,
          data: data,
          queryParameters: queryParameters,
          cancelToken:cancelToken
        ),
      fromJson,
    );
  }


}