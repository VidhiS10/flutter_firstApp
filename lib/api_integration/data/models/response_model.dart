class ApiResponse<T>{
  final bool success;
  final String message;
  final T? data;
  final int? statusCode;
  final Map<String, dynamic>? errors;

  //constructor
  ApiResponse({
    required this.success,
    required this.message,
    this.data,
    this.errors,
    this.statusCode
  });

  //creates a successful API response with data
  factory ApiResponse.success(T data, {String? message}){
    return ApiResponse<T>(
      success: true,
      message: message ?? "success",
      data: data,
      statusCode: 200
    );
  }


  //creates an error API response with error message and optional details
  factory ApiResponse.error(String message, {int? statusCode, Map<String, dynamic>? errors}){
    return ApiResponse(
      success: false,
      message: message,
      statusCode: statusCode,
      errors: errors
    );
  }

}