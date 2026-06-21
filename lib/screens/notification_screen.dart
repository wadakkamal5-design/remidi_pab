import 'package:flutter/material.dart';

class NotificationScreen
    extends StatelessWidget {

  const NotificationScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {

    final notifications = [

      "New SpaceX launch announced",

      "NASA discovers new exoplanet",

      "Breaking Space News Available",

      "Favorite article updated",

      "ISS Mission Completed",
    ];

    return ListView.builder(
      itemCount: notifications.length,
      itemBuilder:
          (context, index) {

        return ListTile(
          leading: const Icon(
            Icons.notifications,
          ),
          title: Text(
            notifications[index],
          ),
        );
      },
    );
  }
}