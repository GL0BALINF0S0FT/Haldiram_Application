import 'package:flutter/material.dart';

class MasterAdminProfilePage extends StatelessWidget {
  final String avatarUrl;
  const MasterAdminProfilePage({Key? key, required this.avatarUrl}) : super(key: key);
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(radius: 48, backgroundImage: NetworkImage(avatarUrl)),
          const SizedBox(height: 16),
          Text('User Profile', style: Theme.of(context).textTheme.headlineMedium),
        ],
      ),
    );
  }
}

