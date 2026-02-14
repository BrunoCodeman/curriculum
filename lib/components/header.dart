import 'package:curriculum/models/personal_data.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final PersonalData personalData;
  const Header({required this.personalData, super.key});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      child: Stack(
        children: [
          // Background Image
          Container(
            height: 100,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage(personalData.backgroundImage),
                fit: BoxFit.fill,
                colorFilter:
                    const ColorFilter.mode(Colors.black26, BlendMode.multiply),
              ),
            ),
          ),
          // Content positioned over the background
          Padding(
            padding: const EdgeInsets.only(left: 50, top: 50),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                // User Avatar
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircleAvatar(
                    backgroundImage: NetworkImage(personalData.avatarUrl),
                    radius: 40.0,
                  ),
                ),
                // User Title
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 150, left: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  personalData.fullName,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  personalData.title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                Text(
                  personalData.graduation,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
