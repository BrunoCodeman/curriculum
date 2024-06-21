import 'package:curriculum/models/personal_data.dart';
import 'package:flutter/material.dart';

class Header extends StatelessWidget {
  final PersonalData personalData;
  const Header({required this.personalData, super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Row(
        children: [
          CircleAvatar(
            backgroundImage: NetworkImage(personalData.avatarUrl),
          ),
          const SizedBox(
            width: 20,
          ),
          Column(
            children: [
              Text(personalData.fullName),
              Text(personalData.title),
              Text(personalData.graduation),
            ],
          ),
        ],
      ),
    );
  }
}
