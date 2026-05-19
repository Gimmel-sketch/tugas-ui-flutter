import 'package:flutter/material.dart';

class UserAvatar extends StatelessWidget {
  final double radius;
  final bool isGroup;
  final String? avatarUrl;

  const UserAvatar({
    super.key,
    this.radius = 20,
    this.isGroup = false,
    this.avatarUrl,
  });

  @override
  Widget build(BuildContext context) {
    if (avatarUrl != null) {
      return CircleAvatar(
        radius: radius,
        backgroundImage: NetworkImage(avatarUrl!),
      );
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: const Color(0xFFDFE5E7),
      child: Icon(
        isGroup ? Icons.group : Icons.person,
        color: const Color(0xFF8C8C8C),
        size: radius * 1.1,
      ),
    );
  }
}
