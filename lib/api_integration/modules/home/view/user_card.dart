import 'package:first_app/api_integration/data/models/user_model.dart';
import 'package:flutter/material.dart';

class UserCard extends StatelessWidget {
  final UserModel user;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const UserCard({Key? key,required this.user,required this.onDelete,required this.onTap}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin:  EdgeInsets.symmetric(vertical: 5, horizontal: 15),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: ListTile(
        leading: CircleAvatar(
          child: Text(user.name!.isNotEmpty
              ? user.name![0].toUpperCase()
              : "?",
            style: TextStyle(fontWeight: FontWeight.bold),),
        ),
        title: Text(user.name!.toString()),
        subtitle: Text(user.email!.toString()),
        trailing: IconButton(onPressed: onDelete, icon: Icon(Icons.delete)),
        onTap: onTap,
      ),
    );
  }
}

class UserDetailsSheet extends StatelessWidget {
  final UserModel user;

  const UserDetailsSheet({Key? key, required this.user}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
              color: Colors.yellow[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // now create User Avatar
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.brown[100],
            child: Text(
              user.name!.isNotEmpty
                  ? user.name![0].toUpperCase()
                  : "?",
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 16,),
          ElevatedButton(onPressed: ()=> Navigator.pop(context),
            child: Text('close', style: TextStyle(color: Colors.white),),
            style: ElevatedButton.styleFrom(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              backgroundColor: Colors.red
            ),
          )
        ],
      ),
    );
  }
}
