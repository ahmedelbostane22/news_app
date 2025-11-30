import 'package:flutter/material.dart';
import 'package:news_app/Core/constans/routes/app_routes.dart';

class AppDawerWidget extends StatefulWidget {
  const AppDawerWidget({Key? key}) : super(key: key);

  @override
  State<AppDawerWidget> createState() => _AppDawerWidgetState();
}

class _AppDawerWidgetState extends State<AppDawerWidget> {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          const DrawerHeader(
            decoration: BoxDecoration(color: Colors.blue),
            child: Text('Drawer Header'),
          ),

          ListTile(
            leading: const Icon(Icons.settings),
            title: const Text('Settings'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.favorite),
            title: const Text('favorites'),
            onTap: () {
              Navigator.of( context).pushNamed(AppRoutes.favorite);
            },
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Profile'),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Logout'),
            onTap: () {},
          ),
        ],
      ),
    );
  }
}
