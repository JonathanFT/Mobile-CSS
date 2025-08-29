import 'package:flutter/material.dart';
import 'package:get/get.dart';

class Topbar extends StatelessWidget implements PreferredSizeWidget {
  const Topbar({super.key});

  @override
  Widget build(BuildContext context) {
    return AppBar(
      backgroundColor: Colors.white,
      automaticallyImplyLeading: false,
      leading: IconButton(
        icon: const Icon(
          Icons.menu,
          size: 35,
          color: Colors.black,
        ),
        onPressed: () {
          Scaffold.of(context).openDrawer();
        },
      ),
      actions: [
        IconButton(
          icon: const Icon(Icons.message, size: 30, color: Colors.blue),
          onPressed: () {
            // Menggunakan Get.toNamed() untuk navigasi
            Get.toNamed('/entry');
          },
        ),
        IconButton(
          icon: const Icon(Icons.folder_open, size: 35, color: Color.fromARGB(255, 212, 181, 59)),
          onPressed: () {
            // Menggunakan Get.toNamed()
            Get.toNamed('/inquiry');
          },
        ),
        IconButton(
          icon: const Icon(Icons.account_circle, size: 35, color: Color.fromARGB(255, 146, 146, 146)),
          onPressed: () {
            // Menggunakan Get.toNamed()
            Get.toNamed('/profile');
          },
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}