import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:first_app/api_integration/core/constants/api_constants.dart';
import 'package:first_app/api_integration/data/services/storage_services.dart';
import 'package:get/get.dart' as getx ;
import 'package:dio/dio.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'api_provider.dart' as _dio;

class ApiProvider {
  static ApiProvider? _instance;
  late Dio _dio;
  final _storageService = getx.Get.find<StorageServices>();

  ApiProvider._internal(){
    _dio = Dio();
    _initializeInterceptors();
  }

  factory ApiProvider(){
    _instance ??= ApiProvider._internal();
    return _instance!;
  }

  void _initializeInterceptors() {
    _dio.options = BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        connectTimeout: Duration(milliseconds: ApiConstants.connectTimerOutsMs),
        receiveTimeout: Duration(milliseconds: ApiConstants.receiveTimerOutsMs),
        sendTimeout: Duration(milliseconds: ApiConstants.sendTimerOutsMs),
        headers: {
          'Content-Type': ApiConstants.contentType,
          'Accept': ApiConstants.contentType
        }
    );

    _dio.interceptors.add(
        InterceptorsWrapper(
            onRequest: (options, handler) async {
              final token = _storageService.getToken();
              if (token != null) {
                options.headers[ApiConstants.authorization] = 'Bearer $token';
              }

              //language headers
              final language = _storageService.getLanguage() ?? 'en';
              options.headers[ApiConstants.acceptLanguage] = language;

              //check connectivity
              // final connectivity = Connectivity().checkConnectivity();
              final connectivity = await Connectivity().checkConnectivity();

              if (connectivity == ConnectivityResult.none) {
                throw DioException(
                  requestOptions: options,
                  error: "No internet connection",
                  type: DioExceptionType.connectionError,
                );
              }
              handler.next(options);
            },


            onResponse: (response, handler) {
              handler.next(response);
            },

            onError: (error, handler) async {
              if (error.response?.statusCode == 401) {
                await _handleTokenExpiration();
              }
              handler.next(error);
            }
        )
    );

    if (getx.Get.isLogEnable) { //GetX logging is enabled
      _dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: true,
        error: true,
        compact: true,
      ));
    } //If logging is enabled, print full API request & response details in console
  }

  Future<void> _handleTokenExpiration() async {
    _storageService.removeToken();

    //navigate to login screen if token exp.
    getx.Get.offAllNamed('/login');
  }


//----------------------create api call--------------------

//get
  Future<Response> get(String path, {
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.get(
          path,
          queryParameters: queryParameters,
          options: options,
          cancelToken: cancelToken
      );
      return response;
    } catch (e) {
      throw handleError(e);
    }
  }

//post
  Future<Response> post(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.post(
          path,
          data: data,
          queryParameters: queryParameters,
          options: options,
          cancelToken: cancelToken
      );
      return response;
    } catch (e) {
      throw handleError(e);
    }
  }

//put
  Future<Response> put(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.put(
          path,
          data: data,
          queryParameters: queryParameters,
          options: options,
          cancelToken: cancelToken
      );
      return response;
    } catch (e) {
      throw handleError(e);
    }
  }

//delete
  Future<Response> delete(String path, {
    dynamic data,
    Map<String, dynamic>? queryParameters,
    Options? options,
    CancelToken? cancelToken,
  }) async {
    try {
      final response = await _dio.delete(
          path,
          data: data,
          queryParameters: queryParameters,
          options: options,
          cancelToken: cancelToken
      );
      return response;
    } catch (e) {
      throw handleError(e);
    }
  }

  handleError(dynamic error) {
    if (error is DioException) {
      switch (error.type) {
        case DioExceptionType.connectionTimeout:
          return Exception("connection timeout");
        case DioExceptionType.sendTimeout:
          return Exception("send timeout");
        case DioExceptionType.receiveTimeout:
          return Exception("receive timeout");
        case DioExceptionType.badResponse:
          return Exception(_handleStatusCode(error.response?.statusCode));
        case DioExceptionType.cancel:
          return Exception("request cancelled");
        case DioExceptionType.unknown:
          return Exception("unknown error detected");
        default:
          return Exception('something went wrong!');
      }
    }
  }

  _handleStatusCode(int? statusCode) {
    switch (statusCode) {
      case 400:
        return 'bad request';
      case 401:
        return 'unauthorized';
      case 403:
        return 'forbidden';
      case 404:
        return 'not found';
      case 409:
        return 'conflict';
      case 500:
        return 'internet server error';
      case 502:
        return 'bad gateway';
      case 503:
        return 'service unavailable';
      default :
        return 'something went wrong';
    }
  }
}