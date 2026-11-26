import 'package:flutter/material.dart';

import '../theme/theme.dart';

import '../../model/profile_tile_model.dart';

TileData phone =TileData(icon:Icons.phone, title: "Phone Number", value: "+123 456 7890");
TileData address = TileData(icon: Icons.location_on, title:"Address", value: "The Ancient Kingdom");
TileData address1 = TileData(icon: Icons.location_on, title:"Address", value: "The Ancient Kingdom");
TileData address2 = TileData(icon: Icons.location_on, title:"Address", value: "The Ancient Kingdom");
TileData address3 = TileData(icon: Icons.location_on, title:"Address", value: "The Ancient Kingdom");
ProfileData aang =ProfileData(name: 'Aang', position: 'The last air bender', tiles: [phone, address,address1, address2, address3], avatarUrl: 'assets/image/aang.png');

class ProfileApp extends StatelessWidget {
  const ProfileApp({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary.withAlpha(100),
      appBar: AppBar(
        backgroundColor: AppColors.primary,
        title: const Text(
          'CADT student Profile',
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Center(
        child: ListView(
          children: [
            const SizedBox(height: 40),
             Center(
               child: CircleAvatar(
                radius: 60,
                backgroundImage: AssetImage(aang.avatarUrl),
                           ),
             ),
            const SizedBox(height: 20),
            Center(
              child: Text(
                aang.name,
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primary,
                ),
              ),
            ),
             Center(
               child: Text(
                aang.position,
                style: TextStyle(
                  fontSize: 16,
                  color: Colors.grey,
                ),
                           ),
             ),
            SizedBox(height: 20),
    ...aang.tiles.map((tile) {
      return ProfileTile(
        icon: tile.icon,
        title: tile.title,
        data: tile.value,
      );
    }),

          ],
        ),
      ),
    );
  }
}

class ProfileTile extends StatelessWidget {
  const ProfileTile({
    super.key,
    required this.icon,
    required this.title,
    required this.data,
  });

  final IconData icon;
  final String title;
  final String data;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        child: ListTile(
          leading: Icon(icon, color: AppColors.primary),
          title: Text(title),
          subtitle: Text(data),
        ),
      ),
    );
  }
}
