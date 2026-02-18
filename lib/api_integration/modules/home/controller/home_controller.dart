import 'package:first_app/api_integration/core/helpers.dart';
import 'package:first_app/api_integration/data/models/user_model.dart';
import 'package:first_app/api_integration/data/repositories/user_repositories.dart';
import 'package:get/get.dart';

class HomeController extends GetxController{
  final UserRepositories _userRepositories = UserRepositories();

  //Reactive Variable
  final RxList<UserModel> users=<UserModel>[].obs;
  final RxBool isLoading = false.obs;
  final RxBool hasError = false.obs;
  final RxString errorMessage ="".obs;

  @override
  void onInit() {
    super.onInit();
    fetchUser();
  }

  Future<void> fetchUser() async{
    try{
      isLoading.value =true;
      hasError.value = false;
      errorMessage.value ="";

      final response = await _userRepositories.getUsers();

      if(response.success && response.data != null){
        users.assignAll(response.data!);
      }
      else{
        hasError.value= true;
        errorMessage.value=response.message;
        AppHelper.showSnackBar(title: "Error", message: response.message, isError: true);
      }
    }catch(e){
      hasError.value =true;
      errorMessage.value="An unexpected error occurred!";
      AppHelper.showSnackBar(title: "Error", message: errorMessage.value, isError: true);
    }
    finally{
      isLoading.value= false;
    }
  }

  Future<void> refreshUsers() async{
    await fetchUser();
  }

  Future<UserModel?> getUserById(int id) async{
    try{
      isLoading.value=true;
      hasError.value=false;
      errorMessage.value="";
      final response = await _userRepositories.getUserById(id);
      if(response.success && response.data != null){
        return response.data;
      }else{
        AppHelper.showSnackBar(title: "Error", message: "Failed to fetch user", isError: true);
        return null;
      }
    }
    catch(e){
      AppHelper.showSnackBar(title: "Error", message: "Failed to fetch user", isError: true);
      // AppHelper.showSnackBar(title: "Error", message: "Failed to fetch user", isError: true);
    }
    finally{
      isLoading.value=false;
    }
  }

  Future<void> deleteUser(int id) async{
    try{
      isLoading.value=true;
      final response = await _userRepositories.deleteUser(id);
      if(response.success){
        users.removeWhere((user)=> user.id == id);
        AppHelper.showSnackBar(title: "Success",  message: "User deleted successfully!");
      }else{
        AppHelper.showSnackBar(title: "Error",  message: response.message, isError: true);
      }
    }catch(e){
      AppHelper.showSnackBar(title: "Error",  message: "Failed to delete user", isError: true);
    }finally{
      isLoading.value=false;
    }
  }

  void retry(){
    fetchUser();
  }
}