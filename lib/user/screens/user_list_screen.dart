import 'package:flutter/material.dart';
import 'package:int_prep/builder.dart';
import 'package:int_prep/user/services/api_services.dart';

class UserListScreen extends StatelessWidget {
  UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // List<User?> users = [];
    List<String> users = [];


    return Scaffold(
      appBar: AppBar(title: const Text("Users")),

      // body: ListView(
      //   children: users
      //       .map((user) => ListTile(title: Text(user?.name ?? 'N/A')))
      //       .toList(),
      // ),
      body: FutureBuilder(
        future: ApiService.fetchUser(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            CircularProgressIndicator();
          }

          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (!snapshot.hasData) {
            return Center(child: Text('No data available'));
          }

          final users = snapshot.data!;

          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];

              return ListTile(
                leading: CircleAvatar(child: Text(user.id.toString())),
                title: Text(user.name),
                subtitle: Text(user.email),
              );
            },
          );
        },
      ),
    );
  }
}
