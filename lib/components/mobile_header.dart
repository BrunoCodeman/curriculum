import 'package:curriculum/models/personal_data.dart';
import 'package:flutter/material.dart';

class MobileHeader extends StatelessWidget {
  final PersonalData personalData;
  const MobileHeader({required this.personalData, super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image
        Container(
          height: 100,
          width: 375,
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
          padding: const EdgeInsets.all(6.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              // User Avatar
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: CircleAvatar(
                  backgroundImage: NetworkImage(personalData.avatarUrl),
                  radius: 40.0,
                ),
              ),
              // User Title
              Center(
                widthFactor: 1.3,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      personalData.fullName,
                      style: const TextStyle(
                        fontSize: 25,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      personalData.title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      personalData.graduation,
                      style: const TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
