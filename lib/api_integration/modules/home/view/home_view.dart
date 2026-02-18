import 'package:first_app/api_integration/data/models/user_model.dart';
import 'package:first_app/api_integration/modules/home/controller/home_controller.dart';
import 'package:first_app/api_integration/modules/home/view/user_card.dart';
import 'package:first_app/scaffoldClass/appbarCustom.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:get/get.dart';
import 'package:first_app/api_integration/modules/binding/home_binding.dart';

class HomeView extends GetView<HomeController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar("API integration"),
      body: Column(
        children: [
          Expanded(
            child: Obx((){
              if(controller.isLoading.value){
                return const Center(child: CircularProgressIndicator(),);
              }
              if(controller.hasError.value){
                return const Center(child: Text("Error Loading users."),);
              }
              if(controller.users.isEmpty){
                return const Center(child: Text("No user found"),);
              }
              return ListView.builder(
                itemCount: controller.users.length,
                itemBuilder: (context, index){
                  final user=controller.users[index];
                  return UserCard(
                    user: user ,
                    onTap: ()=> _showUserDetails(context, user),
                    onDelete: ()=> _showDeleteDialog(context, user),
                  );
                }
              );
            }),
          )
        ],
      ),
    );
  }

  _showUserDetails(BuildContext context, UserModel user){
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(16))),
      builder: (context) =>UserDetailsSheet(user: user)
    );
  }

  _showDeleteDialog(BuildContext context, UserModel user) {
    showDialog(context: context, builder: (context)=> AlertDialog(
      title: const Text('Delete User'),
      content: Text('are you sure want to delete ${user.name}'),
      actions: [
        TextButton(onPressed: ()=> Navigator.pop(context), child: Text('Cancel')),
        TextButton(onPressed: () {
          Navigator.pop(context);
          controller.deleteUser(user.id!.toInt());
        },
        child: Text('Delete', style: TextStyle(color: Colors.red),)),

      ],
    ));
  }
  
}