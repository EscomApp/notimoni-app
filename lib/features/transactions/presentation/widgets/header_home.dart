  import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';

class HeaderHome extends StatelessWidget {
  final String username;
    final VoidCallback onMenuPressed;

    const HeaderHome({
      super.key,
      required this.username,
      required this.onMenuPressed,
    });


  @override
    Widget build(BuildContext context) {
    return Row(
      children: [
        InkWell(
           onTap: onMenuPressed,
          child: const CircleAvatar(
            radius: 20,
            backgroundColor: Colors.white24,
            child: Icon(Icons.person, color: Colors.white),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            'Bonjour $username',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Iconsax.notification, color: Colors.white),
        ),
        IconButton(
          onPressed: () {},
          icon: const Icon(Iconsax.search_normal, color: Colors.white),
        ),
        IconButton(
          onPressed: (){},
          icon: const Icon(Iconsax.calendar_1, color: Colors.white),
        ),
      ],
    );
  }
}



  