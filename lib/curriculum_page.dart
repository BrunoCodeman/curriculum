import 'package:flutter/material.dart';

class CurriculumPage extends StatelessWidget {
  final language = 'EN';
  const CurriculumPage({super.key});

  @override
  Widget build(BuildContext context) {
    const avatarUrl =
        'https://media.licdn.com/dms/image/D4E03AQHBY_HSMZDX2Q/profile-displayphoto-shrink_800_800/0/1718230023865?e=1724284800&v=beta&t=I_TwgAILgroQxG5HsacUU4TppNQ-AGg0bkPTUo9lWdM';
    return const Column(
      children: [
        Card(
          child: Row(
            children: [
              CircleAvatar(
                backgroundImage: NetworkImage(avatarUrl),
              ),
              SizedBox(
                width: 20,
              ),
              Column(
                children: [
                  Text('Bruno de Oliva Bemfica'),
                  Text('Senior Software Engineer'),
                  Text('Graduated in Systems Analysis and Development (2011)')
                ],
              )
            ],
          ),
        )
      ],
    );
  }
}
