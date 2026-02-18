import 'package:dio/dio.dart';
import 'package:first_app/api_integration/core/constants/api_constants.dart';
import 'package:first_app/api_integration/data/models/response_model.dart';
import 'package:first_app/api_integration/data/models/user_model.dart';
import 'package:first_app/api_integration/data/services/api_services.dart';

class UserRepositories {
  final ApiServices _apiServices= ApiServices();
  CancelToken? _cancelToken;

  //get all user
  Future<ApiResponse<List<UserModel>>> getUsers() async{
    _cancelToken = CancelToken();

    final queryParameters = <String,dynamic>{};

    return await _apiServices.getList<UserModel>(
      ApiConstants.users,
      UserModel.fromJson,
      queryParameters: queryParameters.isNotEmpty ? queryParameters : null,
      cancelToken: _cancelToken,
    );
  }

  //get user by id
  Future<ApiResponse<UserModel>> getUserById(int id) async{
    _cancelToken=CancelToken();

    return await _apiServices.get(
      '${ApiConstants.users}/$id',
      (data)=> UserModel.fromJson(data),
      cancelToken: _cancelToken
    );
  }

  //create new user
  Future<ApiResponse<UserModel>> createUser(UserModel user) async{
    _cancelToken = CancelToken();
    return await _apiServices.post(
      ApiConstants.users,
        (data) => UserModel.fromJson(user),
      data: user.toJson(),
      cancelToken: _cancelToken
    );
  }

  //update user
  Future<ApiResponse<UserModel>> updateUser(UserModel user) async{
    _cancelToken = CancelToken();
    return await _apiServices.put<UserModel>(
      '${ApiConstants.users}/${user.id}',
        (data) => UserModel.fromJson(user),
      data: user.toJson(),
      cancelToken: _cancelToken
    );
  }

  //delete user
  Future<ApiResponse<bool>> deleteUser(int id) async{
    _cancelToken = CancelToken();
    return await _apiServices.delete<bool>(
      '${ApiConstants.users}/$id',
        (data)=> true,
      cancelToken: _cancelToken
    );
  }

  void cancelRequest(){
    _cancelToken?.cancel("Request cancelled by the user");
  }

}