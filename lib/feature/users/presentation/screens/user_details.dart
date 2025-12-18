import 'package:flutter/material.dart';

import '../../domain/entities/user.dart';

class UserDetails extends StatelessWidget {
  const UserDetails({super.key, required this.user});
  final User user;

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text(user.firstName)));
  }
}