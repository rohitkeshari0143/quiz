import 'dart:developer';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:codekameleon/extension/context_extension.dart';
import 'package:codekameleon/features/profile/profile_screen.dart';
import 'package:codekameleon/model/user_model.dart';
import 'package:flutter/material.dart';

class LeaderboardCard extends StatelessWidget {
  const LeaderboardCard({super.key, required this.user, required this.index});
  final UserModel user;
  final int index;

  @override
  Widget build(BuildContext context) {
    final colorScheme = context.colorScheme;

    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: ListTile(
        onTap: () {
          log("the tap ${user.name}");
          Navigator.push(
              context,
              MaterialPageRoute(
                  builder: (context) => ProfileScreen(user: user)));
        },
        leading: CircleAvatar(
          backgroundColor: colorScheme.primaryContainer,
          backgroundImage: user.imageUrl != null
              ? CachedNetworkImageProvider(user.imageUrl!)
              : null,
          child: user.imageUrl == null
              ? Text(
                  "#$index",
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.onPrimaryContainer,
                  ),
                )
              : null,
        ),
        title: Text(
          user.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              "${user.points}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(width: 8),
            Icon(Icons.star_rounded, color: Colors.amber.shade700),
          ],
        ),
      ),
    );
  }
}
