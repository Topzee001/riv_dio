import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:int_prep/feature/users/presentation/providers/user_provider.dart';
import 'package:int_prep/feature/users/presentation/screens/user_details.dart';

class UserScreen extends ConsumerWidget {
  const UserScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final userState = ref.watch(usersProvider);

    return Scaffold(
      appBar: AppBar(title: Text('list sample')),
      body: userState.when(
        data: (users) {
          return ListView.builder(
            itemCount: users.length,
            itemBuilder: (context, index) {
              final user = users[index];
              return ListTile(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => UserDetails(user: user),
                    ),
                  );
                },
                title: Text(user.firstName),
                subtitle: Text(user.email),
              );
            },
          );
        },
        error: (e, _) =>
            Center(child: Text(e.toString())), // Explicitly return the widget
        loading: () => const Center(
          child: CircularProgressIndicator(),
        ), // Center the loading indicator
      ),
    );
  }
}
